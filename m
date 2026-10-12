From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btcpayserver: 2.4.2 -> 2.4.5
Date: Mon, 12 Oct 2026 19:44:45 +0000
Message-ID: <573332.patch.698f716628e5@nixpkgs.nixlore.dev>
In-Reply-To: <573332@nixpkgs.nixlore.dev>
References: <573332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573332/commits/698f716628e5fb273fe0a70c8402cf60ce98f653
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btcpayserver/deps.json   | 271 ++++++++++++-----------
 pkgs/by-name/bt/btcpayserver/package.nix |   6 +-
 pkgs/by-name/bt/btcpayserver/update.sh   |   3 -
 3 files changed, 147 insertions(+), 133 deletions(-)

diff --git a/pkgs/by-name/bt/btcpayserver/deps.json b/pkgs/by-name/bt/btcpayserver/deps.json
index eb0349dd9cd4..49ac46fd58a7 100644
--- a/pkgs/by-name/bt/btcpayserver/deps.json
+++ b/pkgs/by-name/bt/btcpayserver/deps.json
@@ -6,38 +6,38 @@
   },
   {
     "pname": "AngleSharp",
-    "version": "1.7.0",
-    "hash": "sha256-ltWbyN4Bb993PayYfWQmTLpaPR+8Gf11NrkuLLKMqNU="
+    "version": "1.7.2",
+    "hash": "sha256-1X13CsRhBZUnovpom/1x2uNYJwoNLQO7gLs/L3x1szw="
   },
   {
     "pname": "AngleSharp.Css",
-    "version": "1.0.1",
-    "hash": "sha256-xWopyn/8oPkEpc/puQehpDFCo9fbf4cfvG4tcchq09Y="
+    "version": "1.0.2",
+    "hash": "sha256-vfAKu0IE5hx5QJXMSB3lK2ds6poeDsse4rOOS2yAXmI="
   },
   {
     "pname": "AWSSDK.Core",
-    "version": "3.7.303.14",
-    "hash": "sha256-RtJmPF0tXcGmr0gWkqfZF4upP77GFL2HTnjHyP7UnNs="
+    "version": "4.0.3.16",
+    "hash": "sha256-ICS3EgrHPZeuJhbhN/CXw2higzUGhpbXaF+NiOjTaxA="
   },
   {
     "pname": "AWSSDK.S3",
-    "version": "3.7.307.15",
-    "hash": "sha256-kZugED0UM5aLbwdsQl4JY7YvEltfX2Snu0b91AkIeak="
+    "version": "4.0.18.8",
+    "hash": "sha256-WV18lwvOAvhNqOW1ZMAMG9ktk9prfbRq/J97m8pQ5fM="
   },
   {
     "pname": "Azure.Core",
-    "version": "1.36.0",
-    "hash": "sha256-lokfjW2wvgFu6bALLzNmDhXIz3HXoPuGX0WfGb9hmpI="
+    "version": "1.50.0",
+    "hash": "sha256-8Pjz0/2wTLK5uY7G5qrxQr4CsmrjiR8gL4g6zJymj5s="
   },
   {
     "pname": "Azure.Storage.Blobs",
-    "version": "12.19.1",
-    "hash": "sha256-E7QHJrhQjQjGhFq4GoQpyVGR6uKfA91NGcyziRfdr2U="
+    "version": "12.27.0",
+    "hash": "sha256-Ag8kMe/NBfq+HSchFzm0VAAo9xVnrKHFHUjbQ4KpSh0="
   },
   {
     "pname": "Azure.Storage.Common",
-    "version": "12.18.1",
-    "hash": "sha256-M10Ov1bBV1/U8R3Sp05apS3qFHONQRmAQakQsd17X8I="
+    "version": "12.26.0",
+    "hash": "sha256-GPiEPi/caj5z2cMFP5TUx/Jrj/zXZmA/xqC9CEoI+qQ="
   },
   {
     "pname": "BIP78.Sender",
@@ -49,6 +49,11 @@
     "version": "2.6.2",
     "hash": "sha256-Yjk2+x/RcVeccGOQOQcRKCiYzyx1mlFnhS5auCII+Ms="
   },
+  {
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
+  },
   {
     "pname": "BTCPayServer.Hwi",
     "version": "2.0.6",
@@ -56,13 +61,13 @@
   },
   {
     "pname": "BTCPayServer.Lightning.All",
-    "version": "1.7.6",
-    "hash": "sha256-weaWvC+NcL5/3rkGkKEh5Deltiyi0X3CDNdbj4LeC88="
+    "version": "1.7.12",
+    "hash": "sha256-WbFETXdbhxDinZsuDRlDKEqejHAH0W01/g7EnTy0RqQ="
   },
   {
     "pname": "BTCPayServer.Lightning.CLightning",
-    "version": "1.7.5",
-    "hash": "sha256-gahNBgA4tWgMBvx7kL3vh5Eq/ZgjH6P3Rmc0FAvH34Y="
+    "version": "1.7.9",
+    "hash": "sha256-QQjiWnNADGwsojtxFtgDUUJk71dSE6YzdS3z1d6qKZU="
   },
   {
     "pname": "BTCPayServer.Lightning.Common",
@@ -71,28 +76,28 @@
   },
   {
     "pname": "BTCPayServer.Lightning.Common",
-    "version": "1.7.1",
-    "hash": "sha256-BCugPGQ1Pb4V6zbcproD8OjH0zW5PWbqviCDv59lcxE="
+    "version": "1.7.4",
+    "hash": "sha256-UMl/vAz6fYqZvXtwBdvkNPNZW0OrsU2XA1EXEaY/EFk="
   },
   {
     "pname": "BTCPayServer.Lightning.Eclair",
-    "version": "1.7.1",
-    "hash": "sha256-b81YxcY9qNl6M5sg9Adq8O8zcKGOtJaTL9U33u5zG4A="
+    "version": "1.7.4",
+    "hash": "sha256-D9ATUxibK+4YCw50+Pg+llkmddXAFuMhqGHNa7UvLI8="
   },
   {
     "pname": "BTCPayServer.Lightning.LND",
-    "version": "1.7.1",
-    "hash": "sha256-OqxqqDVxBe5hy4fDz5GqOLVodQQgdJlQRFGg9lpCYyA="
+    "version": "1.7.5",
+    "hash": "sha256-jTO2hjmUg6cBnCf6C9ESHyHXOMv7cHART9DtMpZ9oEw="
   },
   {
     "pname": "BTCPayServer.Lightning.LNDhub",
-    "version": "1.7.1",
-    "hash": "sha256-L8gCb1Go9Yf2ZE/yZnbXyLXRIhGgQzMlHDBVD/EH64U="
+    "version": "1.7.5",
+    "hash": "sha256-tl0hJp0s5XsJKNkfIj+nN8620zmhmYl+bfimqzqGv8M="
   },
   {
     "pname": "BTCPayServer.Lightning.Phoenixd",
-    "version": "1.7.1",
-    "hash": "sha256-hPnmmoIwAl+sTzp9Bbu10SfWMdvGmI1a6hnQTLl2VLo="
+    "version": "1.7.5",
+    "hash": "sha256-Cy7H/CdatCnmN6HrOHR7cUy9zm2Jlunnn7TJewHaJxk="
   },
   {
     "pname": "BTCPayServer.NTag424",
@@ -106,8 +111,8 @@
   },
   {
     "pname": "Dapper",
-    "version": "2.1.79",
-    "hash": "sha256-QIGZ+vlnwhSl+nnVZ//s3uwFh/vKJ5kDpgGkmpMjhmw="
+    "version": "2.1.89",
+    "hash": "sha256-NJlK2Rg5N0+KH3mKTHngFsylHqJd42csa5HtEXZjI+8="
   },
   {
     "pname": "DigitalRuby.ExchangeSharp",
@@ -116,73 +121,73 @@
   },
   {
     "pname": "Fido2",
-    "version": "4.0.1",
-    "hash": "sha256-bTTmj5//YSgaUENgXMKXY2s1dAxhtdYNu7TAa4iXbEU="
+    "version": "4.2.0",
+    "hash": "sha256-gXeukm5xaOjGkgYWS+gpokGux7Gu/fzugkjQ3Zexig0="
   },
   {
     "pname": "Fido2.AspNet",
-    "version": "4.0.1",
-    "hash": "sha256-ZxWp3u8vUbE4cOIWtRxK95A1vzC7D8UR6vQE8OJrov4="
+    "version": "4.2.0",
+    "hash": "sha256-AoUUOwEjhlMhZceryBvalbQwGnIVQ1jMWl8PoNFIF6E="
   },
   {
     "pname": "Fido2.Models",
-    "version": "4.0.1",
-    "hash": "sha256-upadIQMUYlznjb/0ZTSpjjkCscSF9NrikGjbP88f5cU="
+    "version": "4.2.0",
+    "hash": "sha256-NKbLJt5l8X7P3X4xsGJ77Lda1VmV0qGJvjqGwHhRMZk="
   },
   {
     "pname": "Google.Api.Gax",
-    "version": "3.6.0",
-    "hash": "sha256-oE4abrFJqwZw8UthsGctxeIyQeJMenvL7AQxxYyJgr4="
+    "version": "4.12.1",
+    "hash": "sha256-U8K+B3QFmWjI6zoF7Z7EPk22dsJ8YcZbbAb1Gaywjog="
   },
   {
     "pname": "Google.Api.Gax.Rest",
-    "version": "3.6.0",
-    "hash": "sha256-VUBV77XD9GaFvWsgC6SdUg1BKitH2Fg1svnanOkcgPU="
+    "version": "4.12.1",
+    "hash": "sha256-mUVXq/N2V81LpfK2K6TY15rtYgm7bpzPDlhpfzW8jF0="
   },
   {
     "pname": "Google.Apis",
-    "version": "1.53.0",
-    "hash": "sha256-iiUK5x5sb3rZ0aT/N++CAPJasyODIGD9Ena/RYfCNGQ="
+    "version": "1.71.0",
+    "hash": "sha256-qkVfe6NWY7HmMWdljpsFQaA9VxUzCDAJ58MGXGO9+WY="
   },
   {
     "pname": "Google.Apis",
-    "version": "1.55.0",
-    "hash": "sha256-0thOeZeFuxm8X87nnXIi+VfZDVVkfOW3iiWoH+s2PLE="
+    "version": "1.72.0",
+    "hash": "sha256-VS9W6ElipbN5WR/Sq5Q3dBMgoROXOzBAoUk1Pht0YQw="
   },
   {
     "pname": "Google.Apis.Auth",
-    "version": "1.53.0",
-    "hash": "sha256-9gnDNlwPoFGSmdIYIzelWn1M3hLKBqt3z4qWxe+c8EY="
+    "version": "1.71.0",
+    "hash": "sha256-m6cC9rKr3qiu+XfEEn8nYtJY8udOksNJXv8lxJVN0lQ="
   },
   {
     "pname": "Google.Apis.Auth",
-    "version": "1.55.0",
-    "hash": "sha256-WVvRgY3+bg4+VX/aOV75688F1n+0vACgexkb9iZMcRM="
+    "version": "1.72.0",
+    "hash": "sha256-lRd8kk2IX/8j4GZlQeoTmwEYqa/x3fo1p2aEJOqHjME="
   },
   {
     "pname": "Google.Apis.Core",
-    "version": "1.53.0",
-    "hash": "sha256-e+8rtwtHSy9wcFhFeqL5y+2LB0MwyzVDISepChSkBTE="
+    "version": "1.71.0",
+    "hash": "sha256-8ZbG1lhtOlzUOzaW7wglRPuFxFJeXwOTJdsCyHDKx5s="
   },
   {
     "pname": "Google.Apis.Core",
-    "version": "1.55.0",
-    "hash": "sha256-WGhYUopf6ZotPHNu20/0hEQpGJapMoQp0jwffi6GO4M="
+    "version": "1.72.0",
+    "hash": "sha256-9nTQ2RO6kIWuqaP0jR5BaPSoD6mxOTd7SsfN0w3azek="
   },
   {
     "pname": "Google.Apis.Storage.v1",
-    "version": "1.55.0.2526",
-    "hash": "sha256-kyglNP8QyxZ53y7HdBGiTzOWRrtK2QXuKWN03jTLCpU="
+    "version": "1.71.0.3920",
+    "hash": "sha256-9K1i8iseHswpTJijSzOQswzzK/5/ushv3dgZU7Iyrzg="
   },
   {
     "pname": "Google.Cloud.Storage.V1",
-    "version": "3.7.0",
-    "hash": "sha256-74ZmhfGXNP3twPcuejbdB/TBUcnaOn+5i4iuP9e8wvA="
+    "version": "4.14.0",
+    "hash": "sha256-z+R26VKQ/sxzRES3KXKuHjooTcnB6pGDztBiW8dZzBM="
   },
   {
     "pname": "HtmlSanitizer",
-    "version": "9.1.982",
-    "hash": "sha256-poXCxuxW8Ln+xCbuHeCh2t35SVAENV0xfCOr2NJomHk="
+    "version": "9.2.1039",
+    "hash": "sha256-QetNfjswzKEpL5gFco7k1C6eVztyhnahkn8IM8cmzrw="
   },
   {
     "pname": "Humanizer.Core",
@@ -206,8 +211,8 @@
   },
   {
     "pname": "MailKit",
-    "version": "4.17.0",
-    "hash": "sha256-LGruedMrHrI0AXHcXOFxsYP2awwPbrC9Q41AeQk4+9U="
+    "version": "4.18.1",
+    "hash": "sha256-w3ncBmlPkTTfKH87ZPhKg4ZaLseFmwfcttqsO6NuBjo="
   },
   {
     "pname": "Microsoft.AspNet.SignalR.Client",
@@ -226,33 +231,33 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Identity.EntityFrameworkCore",
-    "version": "10.0.10",
-    "hash": "sha256-r2ZhBjaF7d5M+HYtN8FsBMK7hndICSefPkbOfigjS9k="
+    "version": "10.0.12",
+    "hash": "sha256-0BKkIV0vClC3mTrjSGdmz/X3DxesYgy5IzkgKZLGWLg="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.10",
-    "hash": "sha256-NIFI6z2X1blS3ab3G/CgY42WuJULni5wTa4X8AMx1c0="
+    "version": "10.0.12",
+    "hash": "sha256-gt6McrmzZRLoBv8dbi+aLPDp7n2c9q9GCbj+xTOJ+WI="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.10",
-    "hash": "sha256-QlXe8Il3kcDQZTSZg3tCvW7c8ERix7lIWvYGSrrleNE="
+    "version": "10.0.12",
+    "hash": "sha256-NO2A2Lk7bB3LTum3kDT1rHdjwc2nYhLRjNm0fShE0II="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Protocols.NewtonsoftJson",
-    "version": "10.0.10",
-    "hash": "sha256-iaG84GdwHEgNNyG7Q9/6NPLg+I91rjEpBjeTowxcm7Y="
+    "version": "10.0.12",
+    "hash": "sha256-RZ0ERD60bcyLkEOyEPWt2A8Z83m06GJNwFeVmCtAWDM="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "1.0.0",
-    "hash": "sha256-cC29sl84h4uVyJq2IPiRNk1G27Zx/Ebn7hLPXbMqvQE="
+    "version": "6.0.0",
+    "hash": "sha256-49+H/iFwp+AfCICvWcqo9us4CzxApPKC37Q5Eqrw+JU="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "1.1.1",
-    "hash": "sha256-fAcX4sxE0veWM1CZBtXR/Unky+6sE33yrV7ohrWGKig="
+    "version": "8.0.0",
+    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
   },
   {
     "pname": "Microsoft.Bcl.Memory",
@@ -281,8 +286,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "5.3.0",
-    "hash": "sha256-eUjU7MDekcbDQxUButcWK7siHx6HmrgdDMLnpGYRVLM="
+    "version": "5.9.0-1.26328.17",
+    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
@@ -291,8 +296,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "5.6.0",
-    "hash": "sha256-Q+34cKCUHLMUdigLSuCunqcpAzagynq7O6LJ09EPu6g="
+    "version": "5.9.0",
+    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
@@ -301,8 +306,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "5.6.0",
-    "hash": "sha256-nrzGZk9oLuCEvhDT+IS+XBVOuHVrwL8RGj0rZFP4SRo="
+    "version": "5.9.0",
+    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
@@ -321,8 +326,8 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.10",
-    "hash": "sha256-xVZPHGNo5BD9rPUD+G8lzOnK5SwqXrXfo5A7dRBUxPE="
+    "version": "10.0.12",
+    "hash": "sha256-fp+YNwzgQXjXBNG8ajuGvaHCVCMPHkh+T6Zm8suDI/U="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
@@ -331,23 +336,23 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.10",
-    "hash": "sha256-On3X52C76cx9WobuQIBu8Rt1IV8dKf2VdY+98SJ2lKo="
+    "version": "10.0.12",
+    "hash": "sha256-a11Hrsmscf9c9CSCEMuqgQvUAxv4+rxo1UQKiq06Z9E="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.10",
-    "hash": "sha256-tOI7t2TWw1a5BLiiUcoVfR8ai23KO5Fqjh7mnskJRsU="
+    "version": "10.0.12",
+    "hash": "sha256-zzmR8wvC/Cv8CMNymH+l7sTf2ZBusYcSM8QXL4KbJxQ="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "10.0.10",
-    "hash": "sha256-yLbrgLp+YZalYX/5OvfOSnZZsKuVDW3dOX1n2BhrY20="
+    "version": "10.0.12",
+    "hash": "sha256-ELwF0de3m7iO5RZZBMJEyjzjgn7PyswFdPmMFQuqk+8="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.10",
-    "hash": "sha256-3YyfZyXSZpdjW1S+qaVNFURiRyzHwy0sofx+gILCZFQ="
+    "version": "10.0.12",
+    "hash": "sha256-mTqJgn7ceg0204YefpZa9PNFcX8CFUhB/D807gh8V5I="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
@@ -386,8 +391,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.10",
-    "hash": "sha256-dbMT/THhkYtvENQvdRMnPrn7lKXxpPKjWQlG1HbvaS8="
+    "version": "10.0.12",
+    "hash": "sha256-tHviUAsJyfG4vHsZPqqnpRXoIYsN+1pDsD9Fss6zF/8="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
@@ -491,8 +496,8 @@
   },
   {
     "pname": "MimeKit",
-    "version": "4.17.0",
-    "hash": "sha256-GpWv+8shoprshuPNB+H+C5saffiKQ6Pek3zhLUGklRo="
+    "version": "4.18.1",
+    "hash": "sha256-W15tP12RW7aPyzlHD0eJ+5TDwggQkjZ3Hih+qDyyQYs="
   },
   {
     "pname": "Mono.TextTemplating",
@@ -501,18 +506,23 @@
   },
   {
     "pname": "NBitcoin",
-    "version": "10.0.1",
-    "hash": "sha256-LdxZgCZNaVKpc5aZXVoM63LIzNM+zvf+Cg2c0nxjtCE="
+    "version": "10.0.11",
+    "hash": "sha256-LvZLfW3MMr/eq5uN4SSWHDVdSysVH3N8XAutZeDeeoo="
+  },
+  {
+    "pname": "NBitcoin",
+    "version": "10.0.14",
+    "hash": "sha256-HtMOQQ8O5YGcint08JbbptlNDAG8S4RuY7ngW9zF4ZU="
   },
   {
     "pname": "NBitcoin",
-    "version": "10.0.8",
-    "hash": "sha256-SnJ60lhDv94oD0370ZyrvFG2LDJ0wkixNP1pIvcq8AA="
+    "version": "10.0.15",
+    "hash": "sha256-Clrc42hzcWJ2dY/c9T6n4X4tKtJCwkUCqso1O7DEPdI="
   },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "6.0.4",
-    "hash": "sha256-BpXLxjmFf1JUud0Mwz/Zph0jPVqrEfa6KiMMnsOeIU8="
+    "version": "6.0.9",
+    "hash": "sha256-4diSOFjJzbALFCOZCkg6qQtk3898BWaL3gC7JvvA0V0="
   },
   {
     "pname": "NBitpayClient",
@@ -521,8 +531,8 @@
   },
   {
     "pname": "NBXplorer.Client",
-    "version": "5.0.8",
-    "hash": "sha256-io1df2tgBDDoZL+55yR7Nmb1JmZBDLpuiV2A7LlRF/c="
+    "version": "5.0.11",
+    "hash": "sha256-cxXGB+AgshzmFvA63srMKkpoPFRxrlZG8ZwmMvxUnbY="
   },
   {
     "pname": "NETStandard.Library",
@@ -539,11 +549,6 @@
     "version": "12.0.1",
     "hash": "sha256-4Xf3RZrJomAh3jaZrEAJX3oPmOowGV8yDB9Y3h0Dw4U="
   },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.1",
-    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
-  },
   {
     "pname": "Newtonsoft.Json",
     "version": "13.0.3",
@@ -606,8 +611,8 @@
   },
   {
     "pname": "QRCoder",
-    "version": "1.7.0",
-    "hash": "sha256-sssSQBTHf1cUWNQYFEEJ8PRLs486ciDsXtrwL+ozZIU="
+    "version": "1.8.0",
+    "hash": "sha256-UvOeFFxUZ/bddmDs6IamiYGDIfgxybE/CSpPyy5DMxI="
   },
   {
     "pname": "runtime.any.System.Collections",
@@ -696,8 +701,8 @@
   },
   {
     "pname": "Serilog",
-    "version": "4.3.0",
-    "hash": "sha256-jyIy4BjsyFXge3aO4GRFAdnX4/rz1MHfBkBDIpCDsTw="
+    "version": "4.4.0",
+    "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
   },
   {
     "pname": "Serilog.AspNetCore",
@@ -760,15 +765,20 @@
     "hash": "sha256-1AYJeHxu4Aimg/MbSn20d2O9KS1LOFD7L6oWJuCousk="
   },
   {
-    "pname": "SSH.NET",
-    "version": "2025.1.0",
-    "hash": "sha256-vtpvE5B+IxoMkq9CQMehoR5ZRtihaHQ4VyhmkkIjL98="
+    "pname": "System.ClientModel",
+    "version": "1.8.0",
+    "hash": "sha256-ZWVhuw3IRk9rZXkXERhesEET2KMMzHjUH/HDI288WK8="
   },
   {
     "pname": "System.CodeDom",
     "version": "6.0.0",
     "hash": "sha256-uPetUFZyHfxjScu5x4agjk9pIhbCkt5rG4Axj25npcQ="
   },
+  {
+    "pname": "System.CodeDom",
+    "version": "7.0.0",
+    "hash": "sha256-7IPt39cY+0j0ZcRr/J45xPtEjnSXdUJ/5ai3ebaYQiE="
+  },
   {
     "pname": "System.Collections",
     "version": "4.0.11",
@@ -846,18 +856,23 @@
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "6.0.0",
-    "hash": "sha256-gSxLJ/ujWthLknylguRv40mwMl/qNcqnFI9SNjQY6lE="
+    "version": "10.0.1",
+    "hash": "sha256-k8EHcxnLitXo0CxoDZAxFmUlJJdKZVsZJ2+9zDMYB94="
   },
   {
     "pname": "System.Linq",
     "version": "4.1.0",
     "hash": "sha256-ZQpFtYw5N1F1aX0jUK3Tw+XvM5tnlnshkTCNtfVA794="
   },
+  {
+    "pname": "System.Management",
+    "version": "7.0.2",
+    "hash": "sha256-bJ21ILQfbHb8mX2wnVh7WP/Ip7gdVPIw+BamQuifTVY="
+  },
   {
     "pname": "System.Memory.Data",
-    "version": "1.0.2",
-    "hash": "sha256-XiVrVQZQIz4NgjiK/wtH8iZhhOZ9MJ+X2hL2/8BrGN0="
+    "version": "8.0.1",
+    "hash": "sha256-cxYZL0Trr6RBplKmECv94ORuyjrOM6JB0D/EwmBSisg="
   },
   {
     "pname": "System.Private.Uri",
@@ -926,32 +941,32 @@
   },
   {
     "pname": "TwentyTwenty.Storage",
-    "version": "2.26.1",
-    "hash": "sha256-/f+ZsEUyBqRNRU1msH2uvVNvrs+5TdhxW/07PCWxvCY="
+    "version": "3.0.0",
+    "hash": "sha256-SbCDp548vgIBKNii/MTk4HMqZXoPg6j13aSmq8qH+m8="
   },
   {
     "pname": "TwentyTwenty.Storage.Amazon",
-    "version": "2.26.1",
-    "hash": "sha256-iBikYcLLjBoweopXo9gbORqKWEowTGzmLiqMsdMxM+g="
+    "version": "3.0.0",
+    "hash": "sha256-OouY0eCAGFMUP26qSGKJLhyg9hWrnEV00RJ4kBqYqGo="
   },
   {
     "pname": "TwentyTwenty.Storage.Azure",
-    "version": "2.26.1",
-    "hash": "sha256-1P1TqeomAe8nmDtlN5XZiH2Nkeq6MSH1gdbTzGAlJRE="
+    "version": "3.0.0",
+    "hash": "sha256-7HJOzwimsHSRJfi186ko7tnwG7W53kkp02P1Tq58k8o="
   },
   {
     "pname": "TwentyTwenty.Storage.Google",
-    "version": "2.26.1",
-    "hash": "sha256-a9bFk18MNYhI0Y32hUx5VjRQD0L5nDxfDAnc7+VKDd4="
+    "version": "3.0.0",
+    "hash": "sha256-hLYy8VM7UaAoOlMsx55bbDNYEu32fP82w2O+8SU2x8o="
   },
   {
     "pname": "TwentyTwenty.Storage.Local",
-    "version": "2.26.1",
-    "hash": "sha256-dUOvIUus5BizZvVMnHFUH6qaTWHJpXLFfsFAVdpvlC4="
+    "version": "3.0.0",
+    "hash": "sha256-l5Xgk3Y+aYM2xRu6SaOZTaeivIb/5BwxxL0Iu4fgqsU="
   },
   {
     "pname": "YamlDotNet",
-    "version": "16.3.0",
-    "hash": "sha256-4Gi8wSQ8Rsi/3+LyegJr//A83nxn2fN8LN1wvSSp39Q="
+    "version": "18.1.0",
+    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
   }
 ]
diff --git a/pkgs/by-name/bt/btcpayserver/package.nix b/pkgs/by-name/bt/btcpayserver/package.nix
index c3e6e05cb7a6..1c597d4d936c 100644
--- a/pkgs/by-name/bt/btcpayserver/package.nix
+++ b/pkgs/by-name/bt/btcpayserver/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "btcpayserver";
-  version = "2.4.2";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "btcpayserver";
     tag = "v${version}";
-    hash = "sha256-UeWiJv6LvKZx4LYy8LBvPTXVNKAIZI1n3qb6sIU5Dd0=";
+    hash = "sha256-zdmsEBk3qT/vaHPP3GEvXfj7H5X6envN443rViToGGo=";
   };
 
   projectFile = "BTCPayServer/BTCPayServer.csproj";
@@ -30,6 +30,8 @@ buildDotnetModule rec {
     mv $out/bin/{BTCPayServer,btcpayserver} || :
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Self-hosted, open-source cryptocurrency payment processor";
     homepage = "https://btcpayserver.org";
diff --git a/pkgs/by-name/bt/btcpayserver/update.sh b/pkgs/by-name/bt/btcpayserver/update.sh
index e1e513702535..18808855c81e 100755
--- a/pkgs/by-name/bt/btcpayserver/update.sh
+++ b/pkgs/by-name/bt/btcpayserver/update.sh
@@ -4,8 +4,5 @@ set -euo pipefail
 scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
 cd "$scriptDir"
 
-echo "Updating nbxplorer"
-../../nb/nbxplorer/update.sh
-echo
 echo "Updating btcpayserver"
 ../../nb/nbxplorer/util/update-common.sh btcpayserver deps.nix
