From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatztv: 26.9.0 -> 26.11.1
Date: Wed, 30 Sep 2026 10:07:39 +0000
Message-ID: <568557.patch.ddddbb35ca0a@nixpkgs.nixlore.dev>
In-Reply-To: <568557@nixpkgs.nixlore.dev>
References: <568557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568557/commits/ddddbb35ca0aa83389f7da277ca62c5ab563f58d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ersatztv/nuget-deps.json | 386 +++++------------------
 pkgs/by-name/er/ersatztv/package.nix     |   4 +-
 2 files changed, 80 insertions(+), 310 deletions(-)

diff --git a/pkgs/by-name/er/ersatztv/nuget-deps.json b/pkgs/by-name/er/ersatztv/nuget-deps.json
index b378340cff5f..3d155c85d002 100644
--- a/pkgs/by-name/er/ersatztv/nuget-deps.json
+++ b/pkgs/by-name/er/ersatztv/nuget-deps.json
@@ -24,21 +24,6 @@
     "version": "1.0.2",
     "hash": "sha256-vfAKu0IE5hx5QJXMSB3lK2ds6poeDsse4rOOS2yAXmI="
   },
-  {
-    "pname": "Azure.Core",
-    "version": "1.46.1",
-    "hash": "sha256-xpb9A2pFHEQ07yVrzq0gpeFBTN9LTqk7iHhg707a5Mg="
-  },
-  {
-    "pname": "Azure.Core",
-    "version": "1.47.1",
-    "hash": "sha256-YJR1bDI9H9lr6p/9QcOWEhnpMD8ePyxxO39S32VAOak="
-  },
-  {
-    "pname": "Azure.Identity",
-    "version": "1.14.2",
-    "hash": "sha256-PpGcGQrzcEzDtTm65gLmjWrt8yavst4VOKDlr+NuLQo="
-  },
   {
     "pname": "Blazored.FluentValidation",
     "version": "2.2.0",
@@ -71,19 +56,14 @@
   },
   {
     "pname": "Dapper",
-    "version": "2.1.79",
-    "hash": "sha256-QIGZ+vlnwhSl+nnVZ//s3uwFh/vKJ5kDpgGkmpMjhmw="
+    "version": "2.1.86",
+    "hash": "sha256-YKmosU8PHZPq0brGsX7iMFskpD0G+lz0jQtWNxdeRhY="
   },
   {
     "pname": "Destructurama.Attributed",
     "version": "5.3.0",
     "hash": "sha256-1hj6Y0MSgjNRCSP90fFoaC3md58pOO9VsZzTpXRWFy0="
   },
-  {
-    "pname": "EFCore.BulkExtensions",
-    "version": "9.0.2",
-    "hash": "sha256-8NLxWeNHvecoASIpTRAXRTyCWedmNW2RvApLY/o6WH4="
-  },
   {
     "pname": "EFCore.BulkExtensions.Core",
     "version": "9.0.2",
@@ -94,26 +74,11 @@
     "version": "9.0.2",
     "hash": "sha256-OGeMAD5dSyrRMqFCkYjlL0VAiA4K362F5mrM3T6lCEI="
   },
-  {
-    "pname": "EFCore.BulkExtensions.Oracle",
-    "version": "9.0.2",
-    "hash": "sha256-c2CzeqhjcEGIzExOQM5nuwx9UQeHcmwlmgbumge2HBc="
-  },
-  {
-    "pname": "EFCore.BulkExtensions.PostgreSql",
-    "version": "9.0.2",
-    "hash": "sha256-BagHXVvL39vemEaEp8G6pP+zc6J/TvuvwVQpuh96zO4="
-  },
   {
     "pname": "EFCore.BulkExtensions.Sqlite",
     "version": "9.0.2",
     "hash": "sha256-o8a71L1izt1bRZtZmc1RWfX7eQqzRsPRintoGS0oDT0="
   },
-  {
-    "pname": "EFCore.BulkExtensions.SqlServer",
-    "version": "9.0.2",
-    "hash": "sha256-D4EjIghikQjDaCx2dviUae0isTrLaksUml3SmeDS7h4="
-  },
   {
     "pname": "Elastic.Clients.Elasticsearch",
     "version": "9.5.2",
@@ -211,8 +176,8 @@
   },
   {
     "pname": "Jint",
-    "version": "4.16.1",
-    "hash": "sha256-OyYrz16tL5UYi0vhWGlWAKgHslAPr+NuZYeTIdU5b9s="
+    "version": "4.16.2",
+    "hash": "sha256-Rsmd+qW6qT0EGMfulpAj7G5ZEKplzaxGV9TYmG6dtZI="
   },
   {
     "pname": "Json.More.Net",
@@ -311,54 +276,44 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
-    "version": "10.0.11",
-    "hash": "sha256-HK+YNKX76vBkfqJaobygRjhF+juBasan8Qi6+aB6tyA="
+    "version": "10.0.12",
+    "hash": "sha256-IU/+veKQnThKpmOxuZLV9dCcnDL3ENlVMFb66EzNdfs="
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.OpenIdConnect",
-    "version": "10.0.11",
-    "hash": "sha256-QJT97xf0AFQFqr85zvyGJxt/68jWTFnNd7a/Ljx7TcE="
+    "version": "10.0.12",
+    "hash": "sha256-W3pYq6kIZR6brxV8cWBsgD+lyzVstN0vQ1579WC6Xd4="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.11",
-    "hash": "sha256-/5hoxKRU7e60Zeu6MzAjRk9VChL7I6CzFDz9I9aHGM0="
+    "version": "10.0.12",
+    "hash": "sha256-gt6McrmzZRLoBv8dbi+aLPDp7n2c9q9GCbj+xTOJ+WI="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.11",
-    "hash": "sha256-xaVQXc2DlrhHoachCyxz9e1JoHYV2gkoV/jwHLQLPgg="
+    "version": "10.0.12",
+    "hash": "sha256-NO2A2Lk7bB3LTum3kDT1rHdjwc2nYhLRjNm0fShE0II="
   },
   {
     "pname": "Microsoft.AspNetCore.OpenApi",
-    "version": "10.0.11",
-    "hash": "sha256-RwBH8PntKXwmHFtitnqTTmry1C8hLT+vlDCAjSC0PxQ="
+    "version": "10.0.12",
+    "hash": "sha256-wgFQ5FKNBHSL2RH/mXaOLbLMdL2IryDyC9bKDXL3w+U="
   },
   {
     "pname": "Microsoft.AspNetCore.SpaServices.Extensions",
-    "version": "10.0.11",
-    "hash": "sha256-RMWV6INISPYciFlEBwNGylj7KMN0k9V3PcsQ0I7xnyE="
+    "version": "10.0.12",
+    "hash": "sha256-WVfRch4BCeW5Q7n/EKQIiZNDu8J7evrgytEM7FI6gls="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
     "version": "7.0.0",
     "hash": "sha256-1e031E26iraIqun84ad0fCIR4MJZ1hcQo4yFN+B7UfE="
   },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "8.0.0",
-    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
-  },
   {
     "pname": "Microsoft.Bcl.Cryptography",
     "version": "10.0.2",
     "hash": "sha256-+OYtcWsd1qZcEXadYeA4t6+pyADg1APQCxpKUtP002M="
   },
-  {
-    "pname": "Microsoft.Bcl.Cryptography",
-    "version": "9.0.4",
-    "hash": "sha256-kc98Ghe2N/xl0ruvbDBUYGtFnetvfNIPRLyECmh8RnY="
-  },
   {
     "pname": "Microsoft.Build.Framework",
     "version": "16.10.0",
@@ -404,21 +359,6 @@
     "version": "4.8.0",
     "hash": "sha256-hxpMKC6OF8OaIiSZhAgJ+Rw7M8nqS6xHdUURnRRxJmU="
   },
-  {
-    "pname": "Microsoft.Data.SqlClient",
-    "version": "5.1.6",
-    "hash": "sha256-WKiGbnxb/B1g9yPOpYFRsIqCLn5eOzVY0+L15bhOGHY="
-  },
-  {
-    "pname": "Microsoft.Data.SqlClient",
-    "version": "6.1.2",
-    "hash": "sha256-yk9khPXKcX8ucokd+G4NG4ZX8O9Yxx4wFVaTWz0P8lI="
-  },
-  {
-    "pname": "Microsoft.Data.SqlClient.SNI.runtime",
-    "version": "6.0.2",
-    "hash": "sha256-CQuJfjZYoRxfc07cSzUNCOOdzmUJu0p10J+WpcG2BJ0="
-  },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
     "version": "9.0.15",
@@ -429,11 +369,6 @@
     "version": "9.0.9",
     "hash": "sha256-lNMizqJQQgW49SxgGNh68us1PI5x2XTjLussuNGmC+c="
   },
-  {
-    "pname": "Microsoft.EntityFrameworkCore",
-    "version": "9.0.1",
-    "hash": "sha256-Cq1tZz2WWDEFy7D2xJ6YaBv+ifGwIFHWgKgsVXwbWSA="
-  },
   {
     "pname": "Microsoft.EntityFrameworkCore",
     "version": "9.0.15",
@@ -459,11 +394,6 @@
     "version": "9.0.0",
     "hash": "sha256-b7YR7J6mv7IN0+TQIIm6xKw4heEPol0dLDgxVHAUu7s="
   },
-  {
-    "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "9.0.1",
-    "hash": "sha256-6F6oYj654ceTg9247WgjmOFh7um3Silp/Ziwx5f8CqY="
-  },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
     "version": "9.0.15",
@@ -489,30 +419,15 @@
     "version": "9.0.9",
     "hash": "sha256-fJof6vNwfUynNsVuutVIlCjVVXETqALT4mYOvhf7Dfc="
   },
-  {
-    "pname": "Microsoft.EntityFrameworkCore.SqlServer",
-    "version": "9.0.9",
-    "hash": "sha256-QwdUXYH2wzt1XyZGVQIedTs2smKgaACuhUyJLLFhFfs="
-  },
-  {
-    "pname": "Microsoft.EntityFrameworkCore.SqlServer.Abstractions",
-    "version": "9.0.9",
-    "hash": "sha256-Sl7NEgOjB2vvibD+r/VYnd0vNVXLbMoHNmhyvQ0RGuA="
-  },
-  {
-    "pname": "Microsoft.EntityFrameworkCore.SqlServer.HierarchyId",
-    "version": "9.0.9",
-    "hash": "sha256-B8U2Yzcv4Rl5Hi4PDIywKMecWrNGqcyxrKu1L4/WnJ0="
-  },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "10.0.11",
-    "hash": "sha256-9+Cf0lIhJFmUTg1SXT997J+vU+rhXzaI2WpWJk/cohA="
+    "version": "10.0.12",
+    "hash": "sha256-bt1cj8Q1/UbdVSACqaHOzGSACGBksqBgdDN+533rjkY="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-hhLHPCS06OOGQMlQT3KXU7x5dSp6BN48njsGY/aOFqA="
+    "version": "10.0.12",
+    "hash": "sha256-7pROPFkS/8YZNiSqtuddKKRJ8dRhfLyShg2ywFjGFrw="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
@@ -521,19 +436,14 @@
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.11",
-    "hash": "sha256-1LXlZK3RnwIxdFqG+8BH0+lc7NhKjA99xN2fe/nIq2I="
+    "version": "10.0.12",
+    "hash": "sha256-eesVE88IPtS/p3NiHFkgOoIlx1A3gJXXEWXWgjAS2Mo="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
     "version": "9.0.15",
     "hash": "sha256-nlXdfEfziMtU3cEyadBlwU2ev3d+KtKSt9Sskgejteg="
   },
-  {
-    "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "9.0.4",
-    "hash": "sha256-5uynkW+dK61Zp1+vs5uW6mwpnkZl7mH/bGSQoGjJH2c="
-  },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
     "version": "9.0.9",
@@ -541,8 +451,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.11",
-    "hash": "sha256-hhXsutV4pzMdy8CCG12Pqh4jV/emiQsuWUl1WpClZOs="
+    "version": "10.0.12",
+    "hash": "sha256-0G3p03buPSiw/sZFs5aZOj63sE+8HvcJFlSgjZ4ecss="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -551,8 +461,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-gx/afsc4v9zRAUPsiySt6BcZVSMc9QJE4vqJMQpiOPk="
+    "version": "10.0.12",
+    "hash": "sha256-9zl98oXLKjTIimkpcQwLjthJEzguKucI9zQGC8CRzlE="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -576,8 +486,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.11",
-    "hash": "sha256-qcSKa+uJdahahMucYIIUO1pg/zrlsHlK1kg/lWHP/qo="
+    "version": "10.0.12",
+    "hash": "sha256-/iZ7EyG34YMYPtMEIHG8r1460kSoPh0n+wVQcTZ+ukg="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -586,8 +496,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.11",
-    "hash": "sha256-xuwGge8n7OjS+uS85QiR0LdDORIJ1gm6w3hMXtvuWj8="
+    "version": "10.0.12",
+    "hash": "sha256-uXnGMBkfbEi1SMrYZtgiSg7Q5ue+CrqH9FS1dZe2N3k="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -596,8 +506,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-5PZeQgWmVo8K+7GgKEVAd6xcn+3XVNVzT4cg/DBtjqY="
+    "version": "10.0.12",
+    "hash": "sha256-RmT6sKxLVriTUzP1nunngByKuW3nxXyztuuBkqWmHFU="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -631,8 +541,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.11",
-    "hash": "sha256-cWitHAjZLDzvSzli/C9+BfD7PDSL4c2HzwVdvj/t6PU="
+    "version": "10.0.12",
+    "hash": "sha256-btuSRqd5BqC7kbtjF1xPcM33tJMo086q5ubEx7rPieo="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
@@ -641,8 +551,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-JSjnETAdUU/8ymeWP1OKoXu5sS5COEqwQR4OpiUnavI="
+    "version": "10.0.12",
+    "hash": "sha256-Xs4eZg4/cHyy2L2hkDKUBkNLX6q0XV7m6o5RyTx0TsA="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
@@ -651,8 +561,8 @@
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-4NmJ1/Fgbn45wcD8iy0wV0aU//mCsrcwmLmzHpwJGqU="
+    "version": "10.0.12",
+    "hash": "sha256-SdrSOBqY5kT2i3ERBvBsAdtix/w7Sx55eZuncNDU2ec="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
@@ -661,13 +571,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-8rr3hfiZ649GUTB0t4+R8Yjo+H3ch5yyl5DICPPNv8I="
+    "version": "10.0.12",
+    "hash": "sha256-U1NU8kwyMSLtu8OgkPfADiAe/7iKsQ2wQ+U3ogI9pw8="
   },
   {
     "pname": "Microsoft.Extensions.Http",
-    "version": "10.0.11",
-    "hash": "sha256-eC2HIHZ1JcnO6caUoVENxwjF5eTdk2LhdgCydHSQ0Hs="
+    "version": "10.0.12",
+    "hash": "sha256-eriSK4yWlA8HC0V4J4+qQGwqceeDDR//aaXSt8VtCek="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -676,8 +586,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.11",
-    "hash": "sha256-K8MjBeYsxUdOyY5+QryOojGfc4AkE/FHqrx5MxSuZhU="
+    "version": "10.0.12",
+    "hash": "sha256-U5kZ3JCVbSc6xn0k6Zrn2SqJOEi279NowdDmHlvJVak="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -696,13 +606,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.10",
-    "hash": "sha256-mcqRSYG3QtBlCAUbx7MmaSvG6KKtAFx+E1Z4dAWoTWY="
-  },
-  {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.11",
-    "hash": "sha256-HdUH2q55lbAwMswMdQjX01DrgaxegtbyMo4VYezhB1o="
+    "version": "10.0.12",
+    "hash": "sha256-NOqqYK+2HtPYbi4maergxpDQ4jfopwZrpb20WjhnCec="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -714,11 +619,6 @@
     "version": "8.0.2",
     "hash": "sha256-cHpe8X2BgYa5DzulZfq24rg8O2K5Lmq2OiLhoyAVgJc="
   },
-  {
-    "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.3",
-    "hash": "sha256-5MSY1aEwUbRXehSPHYw0cBZyFcUH4jkgabddxhMiu3Q="
-  },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "9.0.15",
@@ -731,8 +631,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.11",
-    "hash": "sha256-djBqHYNsYC427UNbkyBo9x9lAtX2Ls460ixdRrSdMa8="
+    "version": "10.0.12",
+    "hash": "sha256-7skJFvEdhOpB6UK1nL+C8eMnJth+mb5+4rJCTjFXD/c="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -741,8 +641,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.11",
-    "hash": "sha256-sx6aAZ3i7yZVIzqVcs+W8zT1V/nEua/ZwfnHRJX2Nxo="
+    "version": "10.0.12",
+    "hash": "sha256-ccu5s7F57lHVQWs7hgLXEJvfxhrnQcDDkD/klZ4u1+E="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -751,8 +651,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.11",
-    "hash": "sha256-4z+bHf8r4cFzX2VwW3HdZ44yBjZpfhYzlgzkdpbS7o0="
+    "version": "10.0.12",
+    "hash": "sha256-l+50Kv4MsGNFWCYvklzBErWILQnbjRaVdeVZAx2mOSI="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -764,76 +664,31 @@
     "version": "9.0.15",
     "hash": "sha256-t5zLMH4Vkmuufk53RX0K/sHo7Yy16TuUd8fUd6de0N8="
   },
-  {
-    "pname": "Microsoft.Identity.Client",
-    "version": "4.73.1",
-    "hash": "sha256-cd5ArtDvQK4gdX8M0GHQEsCFWlqpdm6lxvaM2yMHkhc="
-  },
-  {
-    "pname": "Microsoft.Identity.Client.Extensions.Msal",
-    "version": "4.73.1",
-    "hash": "sha256-wc4oHBGKCJhAqNIyD4LlugCFvmyiW5iVzGYP88bnWqs="
-  },
-  {
-    "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "6.35.0",
-    "hash": "sha256-bxyYu6/QgaA4TQYBr5d+bzICL+ktlkdy/tb/1fBu00Q="
-  },
-  {
-    "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "7.7.1",
-    "hash": "sha256-v83O6Gb8s4wGhbRPvOA95t0LSX+MAhF6WpA6qZeK2XM="
-  },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
     "version": "8.19.2",
     "hash": "sha256-vNGK6u6V+S0MIaYTg+sSkRF4XUjM1K+cKuR1a9aRCLs="
   },
-  {
-    "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "7.7.1",
-    "hash": "sha256-vGUx0HYrhDGQiHuIZoe4YOXx3UV9hT+a0krlPGJPQzw="
-  },
   {
     "pname": "Microsoft.IdentityModel.JsonWebTokens",
     "version": "8.19.2",
     "hash": "sha256-j9ai0NrgytDsfQiIijp1Ib4jRGX9lgREQBoE6XW9SOc="
   },
-  {
-    "pname": "Microsoft.IdentityModel.Logging",
-    "version": "7.7.1",
-    "hash": "sha256-JtQclRXgzsFBFnD+kgD59OILf7XkMD2czLupLZkc100="
-  },
   {
     "pname": "Microsoft.IdentityModel.Logging",
     "version": "8.19.2",
     "hash": "sha256-ja8PAYUNwlfIrkL6EOuZ7SgZfRJwIORGG/ETDD1BtRE="
   },
-  {
-    "pname": "Microsoft.IdentityModel.Protocols",
-    "version": "7.7.1",
-    "hash": "sha256-PVS46Ut/2814hy0tdNLahG266hBmepw/fzZ9pku1PNg="
-  },
   {
     "pname": "Microsoft.IdentityModel.Protocols",
     "version": "8.19.2",
     "hash": "sha256-soADEUQsOp1Hytt1qLo+jOOeq7uy7I7tUOWogXeQXFY="
   },
-  {
-    "pname": "Microsoft.IdentityModel.Protocols.OpenIdConnect",
-    "version": "7.7.1",
-    "hash": "sha256-zXRZLfgOG/0l8aF6mZuAVGWB3wYz5uTkTJwlucYPafw="
-  },
   {
     "pname": "Microsoft.IdentityModel.Protocols.OpenIdConnect",
     "version": "8.19.2",
     "hash": "sha256-uSrN5xlG+SXlxg4NACFU2FSlC3V3hYojdhU8lUc687o="
   },
-  {
-    "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "7.7.1",
-    "hash": "sha256-WgbdkeG0R/f+4GJeXlj1WMpFyGv7+iW1JM9Pgt95UFk="
-  },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
     "version": "8.19.2",
@@ -851,18 +706,8 @@
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.7.5",
-    "hash": "sha256-oYeR/8toy23G+YbVWfJUdMHPKdbfaYU2+0sQ9TIX0yA="
-  },
-  {
-    "pname": "Microsoft.SqlServer.Server",
-    "version": "1.0.0",
-    "hash": "sha256-mx/iqHmBMwA8Ulot0n6YFVIKsU1Tx7q4Tru7MSjbEgQ="
-  },
-  {
-    "pname": "Microsoft.SqlServer.Types",
-    "version": "160.1000.6",
-    "hash": "sha256-XU5s3iwz8JIwIrG5Xe8wZJ8cuCUx7q3fOLYzNHmA9jg="
+    "version": "2.12.0",
+    "hash": "sha256-B42H4dhWZye4EID+Xr6X8jh5n0XcNwncX6iShkyiKic="
   },
   {
     "pname": "Mono.TextTemplating",
@@ -871,8 +716,8 @@
   },
   {
     "pname": "MudBlazor",
-    "version": "9.9.0",
-    "hash": "sha256-LYQ8sCFza/uREGa0ojTgduwS7cRGZjVoOK47W5X+owI="
+    "version": "9.10.0",
+    "hash": "sha256-/zpCbc51mnG3UftMNx1DCnEdAkT7zYIdiXo8sSJThl8="
   },
   {
     "pname": "MySqlConnector",
@@ -886,23 +731,23 @@
   },
   {
     "pname": "NCalc.Core",
-    "version": "7.1.0",
-    "hash": "sha256-sL3K1Rau2c7jF7HBpmc+eHH1UFhHdnRiefbwCFuqn7Q="
+    "version": "7.2.0",
+    "hash": "sha256-/ThIsEol1VpuxSvQRRVEOGZSfvjsjQzcpNqoW49M9Gw="
   },
   {
     "pname": "NCalc.Domain",
-    "version": "7.1.0",
-    "hash": "sha256-BpsPPrtUc2MaSHhDTslgvfZKCPwXo4xYeoWyNdqXlBY="
+    "version": "7.2.0",
+    "hash": "sha256-6gQVvyWXg8nQt5JIYEoQ7IO52+HvWdEa0DNJDqCmR54="
   },
   {
     "pname": "NCalc.Parser",
-    "version": "7.1.0",
-    "hash": "sha256-crnANOgTYq5fYtLk/xaC0hAvspOwIUYGjOlIJfu3EuQ="
+    "version": "7.2.0",
+    "hash": "sha256-vvCVWbIkzwzMBALXetEGbMA3Ln8wzo03akdG44GJ1Qs="
   },
   {
     "pname": "NCalcSync",
-    "version": "7.1.0",
-    "hash": "sha256-NY0EkJttDLiHvylZa/zjxCH1s3nVH9jqaNQJIZzysm0="
+    "version": "7.2.0",
+    "hash": "sha256-afLKSD6FYV66tKe4KBqwK6/eA9tWrqIlHk4bs27nE0s="
   },
   {
     "pname": "NETStandard.Library",
@@ -924,11 +769,6 @@
     "version": "2.0.0",
     "hash": "sha256-Zz4YUTM3o3Am7qlnktfcLROTI6oA4IdpAG0kFigMqkI="
   },
-  {
-    "pname": "NetTopologySuite.IO.SqlServerBytes",
-    "version": "2.1.0",
-    "hash": "sha256-ribA66VZQ9arg5lC59TeSaAQxD0JBRq15acgyFcDrco="
-  },
   {
     "pname": "Newtonsoft.Json",
     "version": "12.0.1",
@@ -954,30 +794,10 @@
     "version": "4.0.1",
     "hash": "sha256-EHBcN4hM9fg34BbHrY8o+mqYh9FYPDb5K6CnEkpUflo="
   },
-  {
-    "pname": "Npgsql",
-    "version": "9.0.3",
-    "hash": "sha256-X3F05GNj3vNVl++VOV5TMYE5dvEe6cx0k+5yWo2Q/+o="
-  },
-  {
-    "pname": "Npgsql.EntityFrameworkCore.PostgreSQL",
-    "version": "9.0.4",
-    "hash": "sha256-jBgcWTQ2Y84rA04OBSzVLzKzYsFC+a1olwbb01wnd0w="
-  },
-  {
-    "pname": "Oracle.EntityFrameworkCore",
-    "version": "9.23.90",
-    "hash": "sha256-+dBRGgIx3OcoxsppqMayAB+57RwjI3ybSI9wj3iGK2A="
-  },
-  {
-    "pname": "Oracle.ManagedDataAccess.Core",
-    "version": "23.9.0",
-    "hash": "sha256-8w1V6G9YHt70ph22JCBAMzxVPrpA5NVJ0rcoRidlHHs="
-  },
   {
     "pname": "Parlot",
-    "version": "1.5.8",
-    "hash": "sha256-v3Kgcg7aXjTeVchKR/GcXS9suqzfmb88wPF67mo9ULM="
+    "version": "1.5.9",
+    "hash": "sha256-3JiGimIhVtTEtA3/VunjdO3XkPrG++4GKVasupZoOow="
   },
   {
     "pname": "Pomelo.EntityFrameworkCore.MySql",
@@ -1026,8 +846,8 @@
   },
   {
     "pname": "Scalar.AspNetCore",
-    "version": "2.17.2",
-    "hash": "sha256-0NxfPh+vVMCeG6a2GDVMkl63NNv34dvwCY8NzqUGtBA="
+    "version": "2.17.3",
+    "hash": "sha256-PBBhutn8yypFOCBUqH+Yawv/T3tftwF3aMigWe9NjDM="
   },
   {
     "pname": "Scriban.Signed",
@@ -1116,8 +936,8 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "4.151.2",
-    "hash": "sha256-msrIlgk3XuxFh95FgsOWt8lfSn4O/xln4YutG08jgGs="
+    "version": "4.152.0",
+    "hash": "sha256-7L1SyZOycaDXgNLrrjdQ3egtuhJlZOHLiqb8dZDtN5o="
   },
   {
     "pname": "SkiaSharp.HarfBuzz",
@@ -1131,18 +951,18 @@
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux.NoDependencies",
-    "version": "4.151.2",
-    "hash": "sha256-Px2y8yD53Sjw+nKPu3JoaEemG2XRC+pbJduO4OQIR6M="
+    "version": "4.152.0",
+    "hash": "sha256-xKHGZUSpzoqHWsdeCLqK2iuJ4M+5Vay//X0MQOCJcgE="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "4.151.2",
-    "hash": "sha256-5gTbSp9vS/2NvDi6wLhc7kJUuLgW8OJzP3xWqi27avk="
+    "version": "4.152.0",
+    "hash": "sha256-rYjYaFJyzh1MOm5UOAqUEFPvVPcPglaH8zuu/ja9tOE="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "4.151.2",
-    "hash": "sha256-h/l6HAeuOwgubESrLZDAc7OpXLg37v5lbx2PD2VodW8="
+    "version": "4.152.0",
+    "hash": "sha256-d+lBv3Om6i3xS0kPaPGxp8ldcwhfQdM+At5aZdzyczI="
   },
   {
     "pname": "SQLite",
@@ -1179,11 +999,6 @@
     "version": "3.0.5",
     "hash": "sha256-EMbT2qxDK7OC3aBsNeX3/8zjYYeSFBvZFlZSfwbvWyU="
   },
-  {
-    "pname": "System.ClientModel",
-    "version": "1.5.1",
-    "hash": "sha256-n4PHKtjmFXo37s5yhfUQ9UbfnWplqHpC+wsvlHxctow="
-  },
   {
     "pname": "System.CodeDom",
     "version": "6.0.0",
@@ -1196,8 +1011,8 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.11",
-    "hash": "sha256-SJ8q/PVeR3pwEb5/Xh7hgq6VWzA/OWx27ULt5qwaOEw="
+    "version": "2.0.12",
+    "hash": "sha256-SUCaKOYrCvfw3JjQcJhyXryXaa8ao7BmctGfYoR7zuk="
   },
   {
     "pname": "System.Composition",
@@ -1234,36 +1049,16 @@
     "version": "8.0.0",
     "hash": "sha256-xhljqSkNQk8DMkEOBSYnn9lzCSEDDq4yO910itptqiE="
   },
-  {
-    "pname": "System.Configuration.ConfigurationManager",
-    "version": "9.0.4",
-    "hash": "sha256-hIde8A2EK+RpUSAMZx/xTVMRVeZWyaquVuSKmWbxrgw="
-  },
   {
     "pname": "System.Diagnostics.EventLog",
     "version": "8.0.0",
     "hash": "sha256-rt8xc3kddpQY4HEdghlBeOK4gdw5yIj4mcZhAVtk2/Y="
   },
-  {
-    "pname": "System.Diagnostics.EventLog",
-    "version": "9.0.4",
-    "hash": "sha256-afF72ywJo/vfJXt2XiI8Lf2zKcvn0F/p280P1w3Fmk4="
-  },
   {
     "pname": "System.Diagnostics.PerformanceCounter",
     "version": "8.0.0",
     "hash": "sha256-CbTL+orc5YcEJfKbBtr/9p/0rNVVOQPz/fOEaA6Pu5k="
   },
-  {
-    "pname": "System.DirectoryServices.Protocols",
-    "version": "8.0.2",
-    "hash": "sha256-kfqxVtIqF8b2FcEi9vCWKKEyQNagg7VZqvrp9ylAWxk="
-  },
-  {
-    "pname": "System.IdentityModel.Tokens.Jwt",
-    "version": "7.7.1",
-    "hash": "sha256-6JfmtdChyt7zd/HKI+/T1HcyesEPx0NNMO/zFJ7lU2c="
-  },
   {
     "pname": "System.IdentityModel.Tokens.Jwt",
     "version": "8.19.2",
@@ -1274,36 +1069,11 @@
     "version": "8.0.0",
     "hash": "sha256-HwpfDb++q7/vxR6q57mGFgl5U0vxy+oRJ6orFKORfP0="
   },
-  {
-    "pname": "System.Memory.Data",
-    "version": "8.0.1",
-    "hash": "sha256-cxYZL0Trr6RBplKmECv94ORuyjrOM6JB0D/EwmBSisg="
-  },
-  {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "8.0.1",
-    "hash": "sha256-KMNIkJ3yQ/5O6WIhPjyAIarsvIMhkp26A6aby5KkneU="
-  },
-  {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "9.0.4",
-    "hash": "sha256-dfOvsCYBR2bGGvwm6tthWB8kdNS6bxoMTS/lxL4t1gA="
-  },
-  {
-    "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "4.5.0",
-    "hash": "sha256-Z+X1Z2lErLL7Ynt2jFszku6/IgrngO3V1bSfZTBiFIc="
-  },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
     "version": "8.0.0",
     "hash": "sha256-fb0pa9sQxN+mr0vnXg1Igbx49CaOqS+GDkTfWNboUvs="
   },
-  {
-    "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "9.0.4",
-    "hash": "sha256-VSlwaKi5WU6J0LYVh/hFfZuSkCG4V99MH2iLwspTrYA="
-  },
   {
     "pname": "TagLibSharp",
     "version": "2.3.0",
diff --git a/pkgs/by-name/er/ersatztv/package.nix b/pkgs/by-name/er/ersatztv/package.nix
index c62e5d686e1d..ab73c80dd75e 100644
--- a/pkgs/by-name/er/ersatztv/package.nix
+++ b/pkgs/by-name/er/ersatztv/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "ersatztv";
-  version = "26.9.0";
+  version = "26.11.1";
 
   src = fetchFromGitHub {
     owner = "ErsatzTV";
     repo = "legacy";
     rev = "v${version}";
-    sha256 = "sha256-oAHwC4IYVvfKRP7CgGYggA5J5jrry0iJXWZH7Oae3Es=";
+    sha256 = "sha256-Yh+mtQ1jhRX6FPYRgqqGzUeo9RSW3P/RNSMU612SyG4=";
   };
   postPatch = ''
     # Remove config of development tools that don't end up in
