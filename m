From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ersatztv: run fetch-deps after sdk update
Date: Wed, 10 Dec 2025 02:44:40 +0000
Message-ID: <469483.patch.d5020fb2463f@nixpkgs.nixlore.dev>
In-Reply-To: <469483@nixpkgs.nixlore.dev>
References: <469483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469483/commits/d5020fb2463f7ba2e7cdf7cebb298bdf564a9ac5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 214 +----------------------
 1 file changed, 2 insertions(+), 212 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index 9207cc69b455..5d37d3d477e1 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -69,11 +69,6 @@
     "version": "4.1.0",
     "hash": "sha256-L/aMCcmE7xLEtap5/H56VwCsDI4N/m8jgoj6SkxM7x8="
   },
-  {
-    "pname": "Castle.Core",
-    "version": "5.1.1",
-    "hash": "sha256-oVkQB+ON7S6Q27OhXrTLaxTL0kWB58HZaFFuiw4iTrE="
-  },
   {
     "pname": "Chronic.Core",
     "version": "0.4.0",
@@ -84,11 +79,6 @@
     "version": "3.10.0",
     "hash": "sha256-XMGTr0gkZxSOC72hrCjpIChpN0c0A19X3TqOAdBtgb4="
   },
-  {
-    "pname": "coverlet.collector",
-    "version": "6.0.4",
-    "hash": "sha256-ieiUl7G5pVKQ4V6rxhEe0ehep0/u1RBD3EAI63AQTI0="
-  },
   {
     "pname": "Dapper",
     "version": "2.1.66",
@@ -99,16 +89,6 @@
     "version": "5.1.0",
     "hash": "sha256-WG4tbTGOz8INa1TAovAv+wvNIhzwGdLimyjhkT3NZ2o="
   },
-  {
-    "pname": "DiffEngine",
-    "version": "11.3.0",
-    "hash": "sha256-aZbLawtOytbKPrF2DQ3dZOwgxjuaGsXKC0LwmlAw6V0="
-  },
-  {
-    "pname": "DotNet.Glob",
-    "version": "3.1.3",
-    "hash": "sha256-5uGSaGY1IqDjq4RCDLPJm0Lg9oyWmyR96OiNeGqSj84="
-  },
   {
     "pname": "EFCore.BulkExtensions",
     "version": "9.0.2",
@@ -154,11 +134,6 @@
     "version": "0.10.1",
     "hash": "sha256-eX9H+arnuPnIzOFQvle4pdDTTpZ0Rw+t7rJ1ohlxbh0="
   },
-  {
-    "pname": "EmptyFiles",
-    "version": "4.4.0",
-    "hash": "sha256-2ej6ZYSr/KSz/Mmh0RavjIMMyHzzTVtyjd9nbW17IwY="
-  },
   {
     "pname": "ExtendedNumerics.BigDecimal",
     "version": "3001.1.0.233",
@@ -334,71 +309,36 @@
     "version": "5.0.0",
     "hash": "sha256-THQ8Z7DAoMDEqAS7feAmAt82NvU7H90Y+jYwC7NwL+0="
   },
-  {
-    "pname": "Microsoft.ApplicationInsights",
-    "version": "2.23.0",
-    "hash": "sha256-5sf3bg7CZZjHseK+F3foOchEhmVeioePxMZVvS6Rjb0="
-  },
   {
     "pname": "Microsoft.AspNetCore.App.Internal.Assets",
-    "version": "10.0.0",
-    "hash": "sha256-IyY5Ymdkmf9S9qRwYXX9rWpzcU3fuDR+ITeaaeJQ/Dk="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
-    "version": "10.0.0",
-    "hash": "sha256-VJREi/phDmn2toJiTvyFbUO0qXG/Ef4QtbeVHLNJNw0="
+    "version": "10.0.1",
+    "hash": "sha256-uLFPj9khqw6mtxY1fpxaRFYKPo5GuDurtYk3eTa6IDw="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
     "version": "9.0.11",
     "hash": "sha256-uz9t6volHVoUM0j1GFXXfWU157ba05TvZBnres47roA="
   },
-  {
-    "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
-    "version": "10.0.0",
-    "hash": "sha256-2AYzgmFvXc1YU/sdQ/c9fLpM2Gs5AMsZbxIquVNZJbw="
-  },
   {
     "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
     "version": "9.0.11",
     "hash": "sha256-RhcnttgtQtLpNkX+yqrKu8wqlrS9muxSA0GLGAfRMJI="
   },
-  {
-    "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.0",
-    "hash": "sha256-CRq0x0z6ox2i4+RX2uthtjBzmBgxjMWk68cAO670v1k="
-  },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
     "version": "9.0.11",
     "hash": "sha256-MeQFvZt5GIEs9IQILjDwC72GlgyIMUH52nxsJbKCNdo="
   },
-  {
-    "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.0",
-    "hash": "sha256-9ZUxFNG00RU0O9e9LTJjIBSZgnWBTZI1sbDy6uXLwBw="
-  },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
     "version": "9.0.11",
     "hash": "sha256-+WtuaFv9zL11yQpFDYv87BeXulu63UkqvH+cNJa3EY4="
   },
-  {
-    "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.0",
-    "hash": "sha256-mf3kOdkliLF4OD+CrmEhMNNDGOPKWGBOBWtX2EV5YEU="
-  },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
     "version": "9.0.11",
     "hash": "sha256-FvIqXjGE0RqejaBu43zcdCA3toYLTELPCRpnJp4kYuk="
   },
-  {
-    "pname": "Microsoft.AspNetCore.SpaServices.Extensions",
-    "version": "10.0.0",
-    "hash": "sha256-Sl0m0+8UGRmmSQcbP5OWznCvXnrrhIvotLL3DbbIgEE="
-  },
   {
     "pname": "Microsoft.AspNetCore.SpaServices.Extensions",
     "version": "9.0.11",
@@ -464,11 +404,6 @@
     "version": "4.8.0",
     "hash": "sha256-hxpMKC6OF8OaIiSZhAgJ+Rw7M8nqS6xHdUURnRRxJmU="
   },
-  {
-    "pname": "Microsoft.CodeCoverage",
-    "version": "18.0.1",
-    "hash": "sha256-G6y5iyHZ3R2shlLCW/uTusio/UqcnWT79X+UAbxvDQY="
-  },
   {
     "pname": "Microsoft.Data.SqlClient",
     "version": "5.1.6",
@@ -569,11 +504,6 @@
     "version": "9.0.9",
     "hash": "sha256-B8U2Yzcv4Rl5Hi4PDIywKMecWrNGqcyxrKu1L4/WnJ0="
   },
-  {
-    "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "10.0.0",
-    "hash": "sha256-fgJ4g1gRX2W+TmNWxboxATYnZQxAGIpvl0EZD3BMVM0="
-  },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
     "version": "9.0.11",
@@ -694,11 +624,6 @@
     "version": "8.0.2",
     "hash": "sha256-UfLfEQAkXxDaVPC7foE/J3FVEXd31Pu6uQIhTic3JgY="
   },
-  {
-    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.0",
-    "hash": "sha256-CncVwkKZ5CsIG2O0+OM9qXuYXh3p6UGyueTHSLDVL+c="
-  },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
     "version": "9.0.10",
@@ -709,11 +634,6 @@
     "version": "9.0.11",
     "hash": "sha256-7ybl+oJ7NkkOX3Ns7KAgaHy3CP2LvI1VBTJ9WbMIYC0="
   },
-  {
-    "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.0",
-    "hash": "sha256-oCcIjmwH8H0n9bT3wQBWdotMvYuoiazfiKrXAs2bLiI="
-  },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
     "version": "9.0.0",
@@ -839,11 +759,6 @@
     "version": "9.0.10",
     "hash": "sha256-qM1mcbTK4YmzcWNC0U5f0cunB2CFafTsNzldH5g9Q7E="
   },
-  {
-    "pname": "Microsoft.Extensions.Logging.Debug",
-    "version": "10.0.0",
-    "hash": "sha256-n/+KRVlsgKm17cJImaoAPHAObHpApW/hf6mMsQFGrvY="
-  },
   {
     "pname": "Microsoft.Extensions.Logging.TraceSource",
     "version": "9.0.10",
@@ -979,11 +894,6 @@
     "version": "3.0.1",
     "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
   },
-  {
-    "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.0.1",
-    "hash": "sha256-0c3/rp9di0w7E5UmfRh6Prrm3Aeyi8NOj5bm2i6jAh0="
-  },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.1.0",
@@ -994,11 +904,6 @@
     "version": "1.6.17",
     "hash": "sha256-Wx9PwlEJPNMq1kp59nJJnLHQ+yNhqCTudcokmlP+tSk="
   },
-  {
-    "pname": "Microsoft.OpenApi",
-    "version": "2.0.0",
-    "hash": "sha256-8eiM3Mx4Hx1etx52RlczoHG2z9XIpWgu2LQtWSt086k="
-  },
   {
     "pname": "Microsoft.SqlServer.Server",
     "version": "1.0.0",
@@ -1009,51 +914,6 @@
     "version": "160.1000.6",
     "hash": "sha256-XU5s3iwz8JIwIrG5Xe8wZJ8cuCUx7q3fOLYzNHmA9jg="
   },
-  {
-    "pname": "Microsoft.Testing.Extensions.Telemetry",
-    "version": "1.9.0",
-    "hash": "sha256-JT91ThKLEyoRS/8ZJqZwlSTT7ofC2QhNqPFI3pYmMaw="
-  },
-  {
-    "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
-    "version": "1.9.0",
-    "hash": "sha256-oscZOEKw7gM6eRdDrOS3x+CwqIvXWRmfmi0ugCxBRw0="
-  },
-  {
-    "pname": "Microsoft.Testing.Extensions.VSTestBridge",
-    "version": "1.9.0",
-    "hash": "sha256-CadXLWD093sUDaWhnppzD9LvpxSRqqt93ZEOFiIAPyw="
-  },
-  {
-    "pname": "Microsoft.Testing.Platform",
-    "version": "1.9.0",
-    "hash": "sha256-6nzjoYbJOh7v/GB7d+TDuM0l/xglCshFX6KWjg7+cFI="
-  },
-  {
-    "pname": "Microsoft.Testing.Platform.MSBuild",
-    "version": "1.9.0",
-    "hash": "sha256-/bileP4b+9RZp8yjgS6eynXwc2mohyyzf6p/0LZJd8I="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.AdapterUtilities",
-    "version": "17.13.0",
-    "hash": "sha256-Vr+3Tad/h/nk7f/5HMExn3HvCGFCarehFAzJSfCBaOc="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "17.13.0",
-    "hash": "sha256-6S0fjfj8vA+h6dJVNwLi6oZhYDO/I/6hBZaq2VTW+Uk="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.0.1",
-    "hash": "sha256-oJbS7SZ46RzyOQ+gCysW7qJRy7V8RlQVa5d8uajb91M="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.0.1",
-    "hash": "sha256-OXYf5vg4piDr10ve0bZ2ZSb+nb3yOiHayJV3cu5sMV4="
-  },
   {
     "pname": "Microsoft.VisualStudio.Threading.Analyzers",
     "version": "17.14.15",
@@ -1149,26 +1009,6 @@
     "version": "9.0.4",
     "hash": "sha256-jBgcWTQ2Y84rA04OBSzVLzKzYsFC+a1olwbb01wnd0w="
   },
-  {
-    "pname": "NSubstitute",
-    "version": "5.3.0",
-    "hash": "sha256-fa6Hn9Qmpia2labWOs1Xp2LnJBOHfrWIwxvqKRRccs0="
-  },
-  {
-    "pname": "NUnit",
-    "version": "4.4.0",
-    "hash": "sha256-5geF5QOF+X/WkuCEgkPVKH4AdKx4U0olpU07S8+G3nU="
-  },
-  {
-    "pname": "NUnit.Analyzers",
-    "version": "4.11.2",
-    "hash": "sha256-bVsDWOuTFtZTetikVdqOZ96SP0VV+XF4GPbGEaBgf8A="
-  },
-  {
-    "pname": "NUnit3TestAdapter",
-    "version": "5.2.0",
-    "hash": "sha256-ybTutL4VkX/fq61mS+O3Ruh+adic4fpv+MKgQ0IZvGg="
-  },
   {
     "pname": "Oracle.EntityFrameworkCore",
     "version": "9.23.90",
@@ -1239,31 +1079,16 @@
     "version": "4.3.0",
     "hash": "sha256-jyIy4BjsyFXge3aO4GRFAdnX4/rz1MHfBkBDIpCDsTw="
   },
-  {
-    "pname": "Serilog.AspNetCore",
-    "version": "10.0.0",
-    "hash": "sha256-z7dY6pY2Kkns20mpzZN2GOfV172gDWpamKDXHyLhEJs="
-  },
   {
     "pname": "Serilog.AspNetCore",
     "version": "9.0.0",
     "hash": "sha256-h58CFtXBRvwhTCrhQPHQMKbp98YiK02o+cOyOmktVpQ="
   },
-  {
-    "pname": "Serilog.Extensions.Hosting",
-    "version": "10.0.0",
-    "hash": "sha256-zFQMZkAPqg+j2ZI0oBN07hO+9MFiyy5YECRbz7msxeU="
-  },
   {
     "pname": "Serilog.Extensions.Hosting",
     "version": "9.0.0",
     "hash": "sha256-bidr2foe7Dp4BJOlkc7ko0q6vt9ITG3IZ8b2BKRa0pw="
   },
-  {
-    "pname": "Serilog.Extensions.Logging",
-    "version": "10.0.0",
-    "hash": "sha256-MgfWK/SJWUPxPzrnCUnxn6Sy+SBVmP3dYd60uy80NdE="
-  },
   {
     "pname": "Serilog.Extensions.Logging",
     "version": "9.0.0",
@@ -1279,11 +1104,6 @@
     "version": "4.0.0",
     "hash": "sha256-89+SaaXp9Pt8YTkTwVuMV3PzlPMg9mOHiFBKs3oHOUs="
   },
-  {
-    "pname": "Serilog.Settings.Configuration",
-    "version": "10.0.0",
-    "hash": "sha256-WJK+wR7XPGAtD+vO+pjF5mn4qy8tO5uWIqHhovL0lAs="
-  },
   {
     "pname": "Serilog.Settings.Configuration",
     "version": "9.0.0",
@@ -1314,11 +1134,6 @@
     "version": "7.0.0",
     "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
   },
-  {
-    "pname": "Shouldly",
-    "version": "4.3.0",
-    "hash": "sha256-7pYi2aGqPIHzyhJelXWRLVCLzBxTiQr0DCTY325q6O8="
-  },
   {
     "pname": "SixLabors.ImageSharp",
     "version": "3.1.12",
@@ -1444,11 +1259,6 @@
     "version": "9.0.4",
     "hash": "sha256-hIde8A2EK+RpUSAMZx/xTVMRVeZWyaquVuSKmWbxrgw="
   },
-  {
-    "pname": "System.Diagnostics.EventLog",
-    "version": "6.0.0",
-    "hash": "sha256-zUXIQtAFKbiUMKCrXzO4mOTD5EUphZzghBYKXprowSM="
-  },
   {
     "pname": "System.Diagnostics.EventLog",
     "version": "8.0.0",
@@ -1479,11 +1289,6 @@
     "version": "8.0.1",
     "hash": "sha256-hW4f9zWs0afxPbcMqCA/FAGvBZbBFSkugIOurswomHg="
   },
-  {
-    "pname": "System.Management",
-    "version": "6.0.1",
-    "hash": "sha256-g7bjwQv6af0kWiYtpXE8qgr1YMdD6Rf97TbhK5TxQG0="
-  },
   {
     "pname": "System.Management",
     "version": "8.0.0",
@@ -1529,31 +1334,16 @@
     "version": "10.0.0",
     "hash": "sha256-2rixQaYGhCM+NjmkxgOBNjJMFcNHr+3TPP+vsRUMj4w="
   },
-  {
-    "pname": "Testably.Abstractions.FileSystem.Interface",
-    "version": "10.0.0",
-    "hash": "sha256-xEDpDTiT1lBFJHoWfJ9htPlwi5nrL5J/QJVj/9Slu48="
-  },
   {
     "pname": "Testably.Abstractions.FileSystem.Interface",
     "version": "10.0.0-pre.1",
     "hash": "sha256-UO/Ly7Qd7AqYOIP52pS1YYoaQgOzzZ5745naHMqULZs="
   },
-  {
-    "pname": "Testably.Abstractions.Interface",
-    "version": "10.0.0",
-    "hash": "sha256-3l5VILA3tf1J0CZJSlNn2vK34+grFSl+MTSjBuS16Mg="
-  },
   {
     "pname": "Testably.Abstractions.Interface",
     "version": "10.0.0-pre.1",
     "hash": "sha256-Te2+jj1jSleYGEJHlrmj9GYTht62mY14E5WCKDHx4pQ="
   },
-  {
-    "pname": "Testably.Abstractions.Testing",
-    "version": "5.0.0",
-    "hash": "sha256-Y5739mTFHJMdJoCFM7FWr668aDOmppWBtt2Oc0I9uPM="
-  },
   {
     "pname": "TimeSpanParserUtil",
     "version": "1.2.0",
