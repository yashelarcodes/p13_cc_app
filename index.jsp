<%@ page import = "java.net.*"%>
<%@ page import = "java.net.http.*"%>
<%@ page import = "org.json.*"%>

<html>
    <head>
        <title>
            Livr Currency Converer App
        </title>
        <style>
            *{
                font-size: 40px;
                text-align: center;
            }
            body{
                background-color: cornsilk;
            }
        </style>
    </head>
    <body>
        <h1>
            Live Currency Converter App
        </h1>
        <form method="POST">
            <input type = "number"
                step = "0.01"
                name = "amt"
                placeholder = "Enter Amount in $"
                required
                />
                <br/>
                <br/>
                <input type="submit"
                    value="Convert to &#8377"
                    name ="btn"
                />
        </form>

        <%
            if(request.getParameter("btn")!=null)
            {
                try
                {
                    double amt = Double.parseDouble(request.getParameter("amt"));

                    String apiUrl ="https://open.er-api.com/v6/latest/USD";

                    HttpClient client = HttpClient.newHttpClient();
                    HttpRequest req = HttpRequest.newBuilder()
                                        .uri(URI.create(apiUrl))
                                        .GET()
                                        .build();
                    HttpResponse<String>res = client.send(req,HttpResponse.BodyHandlers.ofString());
                        String jsonData = res.body();
                        JSONObject jo = new JSONObject(jsonData);
                        JSONObject rates = jo.getJSONObject("rates");
                        double DOLLAR = rates.getDouble("INR");
                        double famt = amt * DOLLAR;
                        String msg = "&#8377;"+String.format("%.2f",famt);
                        out.println(msg);
                    }
                    catch(NumberFormatException e)
                    {
                        out.println("amt Shuold be in Numbers Only");
                    }
                    catch(Exception e)
                    {
                        out.println("issue "+ e);
                    }
                
            }
        %>    
    </body>
</html>