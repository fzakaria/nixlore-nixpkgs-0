From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btcpayserver: 2.4.7 -> 2.5.0
Date: Thu, 10 Dec 2026 22:13:08 +0000
Message-ID: <600524.patch.ab940e05df47@nixpkgs.nixlore.dev>
In-Reply-To: <600524@nixpkgs.nixlore.dev>
References: <600524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600524/commits/ab940e05df47e574cb25fae19ac3531afa674e18
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/btcpayserver/btcpayserver/blob/v2.5.0/Changelog.md
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bt/btcpayserver/deps.json   | 353 +++++++----------------
 pkgs/by-name/bt/btcpayserver/package.nix |   4 +-
 2 files changed, 106 insertions(+), 251 deletions(-)

diff --git a/pkgs/by-name/bt/btcpayserver/deps.json b/pkgs/by-name/bt/btcpayserver/deps.json
index 51c1940ed60c..6cc72a02c8c8 100644
--- a/pkgs/by-name/bt/btcpayserver/deps.json
+++ b/pkgs/by-name/bt/btcpayserver/deps.json
@@ -1,59 +1,24 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.5.0",
-    "hash": "sha256-290+oGXJRDf3q06rRrcQmg3XbKYhgIa6xjn5vUJWRJ4="
+    "version": "1.11.0",
+    "hash": "sha256-SOFaHl4oxbP3AHE1xH4hgXvmHGbGoMKs7W8HRaFTMC0="
   },
   {
     "pname": "AngleSharp",
-    "version": "1.7.2",
-    "hash": "sha256-1X13CsRhBZUnovpom/1x2uNYJwoNLQO7gLs/L3x1szw="
+    "version": "1.11.1",
+    "hash": "sha256-QQa/iv0YTQXRBHJ/pAgmTmSDBFl1vcN0F3vU/G7NpA8="
   },
   {
     "pname": "AngleSharp.Css",
-    "version": "1.0.2",
-    "hash": "sha256-vfAKu0IE5hx5QJXMSB3lK2ds6poeDsse4rOOS2yAXmI="
-  },
-  {
-    "pname": "AWSSDK.Core",
-    "version": "4.0.3.16",
-    "hash": "sha256-ICS3EgrHPZeuJhbhN/CXw2higzUGhpbXaF+NiOjTaxA="
-  },
-  {
-    "pname": "AWSSDK.S3",
-    "version": "4.0.18.8",
-    "hash": "sha256-WV18lwvOAvhNqOW1ZMAMG9ktk9prfbRq/J97m8pQ5fM="
-  },
-  {
-    "pname": "Azure.Core",
-    "version": "1.50.0",
-    "hash": "sha256-8Pjz0/2wTLK5uY7G5qrxQr4CsmrjiR8gL4g6zJymj5s="
-  },
-  {
-    "pname": "Azure.Storage.Blobs",
-    "version": "12.27.0",
-    "hash": "sha256-Ag8kMe/NBfq+HSchFzm0VAAo9xVnrKHFHUjbQ4KpSh0="
-  },
-  {
-    "pname": "Azure.Storage.Common",
-    "version": "12.26.0",
-    "hash": "sha256-GPiEPi/caj5z2cMFP5TUx/Jrj/zXZmA/xqC9CEoI+qQ="
-  },
-  {
-    "pname": "BIP78.Sender",
-    "version": "0.2.5",
-    "hash": "sha256-4NoELK+s5nklvsKYYI23fC/h7CaaKiomWl9kSRCyNlE="
+    "version": "1.6.0",
+    "hash": "sha256-HxGG7HhKB8T56dHKqHC9cUCzK7oZ6NqzkYWqp0epXUA="
   },
   {
     "pname": "BouncyCastle.Cryptography",
     "version": "2.6.2",
     "hash": "sha256-Yjk2+x/RcVeccGOQOQcRKCiYzyx1mlFnhS5auCII+Ms="
   },
-  {
-    "pname": "BouncyCastle.Cryptography",
-    "version": "2.7.0",
-    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
-  },
   {
     "pname": "BTCPayServer.Hwi",
     "version": "2.0.6",
@@ -61,13 +26,13 @@
   },
   {
     "pname": "BTCPayServer.Lightning.All",
-    "version": "1.7.14",
-    "hash": "sha256-dC4hz5tWCY1ilCxZBIZ8Lc3+JnD9fsV9/PJ9vxGONn4="
+    "version": "1.8.8",
+    "hash": "sha256-LBVuc4LVtftBg6H6UD8pQLhom7uEIaKopoC+hN64e5I="
   },
   {
     "pname": "BTCPayServer.Lightning.CLightning",
-    "version": "1.7.10",
-    "hash": "sha256-KgQvei3S/xtLCQyEhLD3lQcg3d7gTrDcbutWT4oaTK0="
+    "version": "1.8.6",
+    "hash": "sha256-yEcLvVZ1U+ZLE9tQf43Q+3OtWuCIHgasGCpXaN58BTw="
   },
   {
     "pname": "BTCPayServer.Lightning.Common",
@@ -76,28 +41,28 @@
   },
   {
     "pname": "BTCPayServer.Lightning.Common",
-    "version": "1.7.5",
-    "hash": "sha256-qifQW9sAjNJNm44UBqNZydNLdZjUB5+dq/Eax75QVj8="
+    "version": "1.8.3",
+    "hash": "sha256-8XTj0ikuIDrKAM6HGKaIZc7v1EM4XVp5t12sy6QMKT4="
   },
   {
     "pname": "BTCPayServer.Lightning.Eclair",
-    "version": "1.7.5",
-    "hash": "sha256-XXXIElZQE25cx/R3Ah0HRidht+Xv2cXoXe1a0SUK79A="
+    "version": "1.8.4",
+    "hash": "sha256-hg3RmHHkB7XkBtf4VZHTxe5hH4lVL/U0q6ljkdg+tJ8="
   },
   {
     "pname": "BTCPayServer.Lightning.LND",
-    "version": "1.7.6",
-    "hash": "sha256-bD7IisjjoKp5SWlL34YxIIra0Oz/+7nBQxbjJ4ASW6w="
+    "version": "1.8.3",
+    "hash": "sha256-foWwgtwXKt7/kJvbNWpKcLdKrXIVVVki33p4WcmQJcw="
   },
   {
     "pname": "BTCPayServer.Lightning.LNDhub",
-    "version": "1.7.7",
-    "hash": "sha256-uh96Og/8kAhy1+PzIDLEnAUNuQjEK18aToF3U+cWbSE="
+    "version": "1.8.4",
+    "hash": "sha256-KxgBTMj2FYD9FJNGM4WzuKb3KTJ/bsNVDP7/xaKDZcA="
   },
   {
     "pname": "BTCPayServer.Lightning.Phoenixd",
-    "version": "1.7.6",
-    "hash": "sha256-xvCose2jPfb48Bw3JpUQY13sRNj+VFo7kFQb0pg+bzo="
+    "version": "1.8.3",
+    "hash": "sha256-+iLR2nmAhi1iRQLlexVWU/uGWVP113CYkzjEknlKsRE="
   },
   {
     "pname": "BTCPayServer.NTag424",
@@ -106,13 +71,13 @@
   },
   {
     "pname": "CsvHelper",
-    "version": "33.1.0",
-    "hash": "sha256-pEfX4o63xupI7uuwe6qa05One0pJ7UbzzJqLh4Shju8="
+    "version": "34.1.0",
+    "hash": "sha256-8ezM2CdY3uBXH+nPvtKoCKOYmqpd3v90dJWUBbIhonI="
   },
   {
     "pname": "Dapper",
-    "version": "2.1.89",
-    "hash": "sha256-NJlK2Rg5N0+KH3mKTHngFsylHqJd42csa5HtEXZjI+8="
+    "version": "2.1.100",
+    "hash": "sha256-YiMjR9LhmmAWLHIxuiiIzOWUuFdLbPtRITNuGjj0MtM="
   },
   {
     "pname": "DigitalRuby.ExchangeSharp",
@@ -121,73 +86,23 @@
   },
   {
     "pname": "Fido2",
-    "version": "4.3.1",
-    "hash": "sha256-ZCqifOuxSkAWKaRthpf2NYNjYSstl/2ir+vDkUyWfFM="
+    "version": "4.3.3",
+    "hash": "sha256-EiCmrFyC3nPB0/Q9ESEfteA1qSOWHOfCL/yEerWcNwM="
   },
   {
     "pname": "Fido2.AspNet",
-    "version": "4.3.1",
-    "hash": "sha256-7/8fIPWPTT2JiZq+IP7wMQMBg3Qj8pMc3XwI/l2W+Gc="
+    "version": "4.3.3",
+    "hash": "sha256-amk4G/IAyU/ELtowDzi5FsElDWnR53ASrpxYim+PaFQ="
   },
   {
     "pname": "Fido2.Models",
-    "version": "4.3.1",
-    "hash": "sha256-+lSNvhRhfK/EJrcl41FtMI+aO+LjgIokKo7fDcjlIeI="
-  },
-  {
-    "pname": "Google.Api.Gax",
-    "version": "4.12.1",
-    "hash": "sha256-U8K+B3QFmWjI6zoF7Z7EPk22dsJ8YcZbbAb1Gaywjog="
-  },
-  {
-    "pname": "Google.Api.Gax.Rest",
-    "version": "4.12.1",
-    "hash": "sha256-mUVXq/N2V81LpfK2K6TY15rtYgm7bpzPDlhpfzW8jF0="
-  },
-  {
-    "pname": "Google.Apis",
-    "version": "1.71.0",
-    "hash": "sha256-qkVfe6NWY7HmMWdljpsFQaA9VxUzCDAJ58MGXGO9+WY="
-  },
-  {
-    "pname": "Google.Apis",
-    "version": "1.72.0",
-    "hash": "sha256-VS9W6ElipbN5WR/Sq5Q3dBMgoROXOzBAoUk1Pht0YQw="
-  },
-  {
-    "pname": "Google.Apis.Auth",
-    "version": "1.71.0",
-    "hash": "sha256-m6cC9rKr3qiu+XfEEn8nYtJY8udOksNJXv8lxJVN0lQ="
-  },
-  {
-    "pname": "Google.Apis.Auth",
-    "version": "1.72.0",
-    "hash": "sha256-lRd8kk2IX/8j4GZlQeoTmwEYqa/x3fo1p2aEJOqHjME="
-  },
-  {
-    "pname": "Google.Apis.Core",
-    "version": "1.71.0",
-    "hash": "sha256-8ZbG1lhtOlzUOzaW7wglRPuFxFJeXwOTJdsCyHDKx5s="
-  },
-  {
-    "pname": "Google.Apis.Core",
-    "version": "1.72.0",
-    "hash": "sha256-9nTQ2RO6kIWuqaP0jR5BaPSoD6mxOTd7SsfN0w3azek="
-  },
-  {
-    "pname": "Google.Apis.Storage.v1",
-    "version": "1.71.0.3920",
-    "hash": "sha256-9K1i8iseHswpTJijSzOQswzzK/5/ushv3dgZU7Iyrzg="
-  },
-  {
-    "pname": "Google.Cloud.Storage.V1",
-    "version": "4.14.0",
-    "hash": "sha256-z+R26VKQ/sxzRES3KXKuHjooTcnB6pGDztBiW8dZzBM="
+    "version": "4.3.3",
+    "hash": "sha256-KaWsKicWp4MLZZcVIvqzK/Q3zM8iWMtVSJ8YOk6som4="
   },
   {
     "pname": "HtmlSanitizer",
-    "version": "9.2.1039",
-    "hash": "sha256-QetNfjswzKEpL5gFco7k1C6eVztyhnahkn8IM8cmzrw="
+    "version": "11.0.88",
+    "hash": "sha256-vR/nIuEkIp+2P8/wS4S26xAlwDfKYLH3WTX5M3HtzD8="
   },
   {
     "pname": "Humanizer.Core",
@@ -211,8 +126,8 @@
   },
   {
     "pname": "MailKit",
-    "version": "4.18.2",
-    "hash": "sha256-y/cZhRYPJK6AorAgqWhweCoWBr2mzxEw/lXXNbKdI1U="
+    "version": "5.1.0",
+    "hash": "sha256-btgC+cgyji+u5stPZtlOmpxEBmyPyD4zzv5iOkEOEPU="
   },
   {
     "pname": "Microsoft.AspNet.SignalR.Client",
@@ -231,43 +146,33 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Identity.EntityFrameworkCore",
-    "version": "10.0.14",
-    "hash": "sha256-yZ3855cjCfCcAnFKYm7vK02+mNW1weHK5Q7p5X4hmcE="
+    "version": "10.0.16",
+    "hash": "sha256-vIfycx6jYtJR6L56ppmSDIOB8zchPYzsGh+HxdwjWtE="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.13",
-    "hash": "sha256-8NGCu/6bEQ6FTzdy1Fim4vfdAsIe/DTOStaVEDyrR/M="
+    "version": "10.0.15",
+    "hash": "sha256-gvhMmUQrOfxYH5mvHkd+hRX/rl2XazOt3Q4c1B5wvPA="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.14",
-    "hash": "sha256-zLk3g2vrYm9xgbV7R0uUOJsnZJ5Y9EMtlOOWek0rPLM="
+    "version": "10.0.16",
+    "hash": "sha256-owlG/m90U0CYZpJdQbYc4nSKKGofYTWrbRDYz+msbuU="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.13",
-    "hash": "sha256-V7TAULWuaFI7qskFda1vSJdv5c881SrAX+1QR/r2QWw="
+    "version": "10.0.15",
+    "hash": "sha256-D8EjcmKLLfq+3R2m4bMeXuENr3WZbJQOlnYot5Q4b1c="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.14",
-    "hash": "sha256-9hnstCqkUQiUnbxPlPfZoZ8Re4bOtvfVYDPkbnJnYZ4="
+    "version": "10.0.16",
+    "hash": "sha256-+lI1As74uTJwJuZmDLQeY0NWcOcPb0C0ChUPZwvizAw="
   },
   {
     "pname": "Microsoft.AspNetCore.SignalR.Protocols.NewtonsoftJson",
-    "version": "10.0.14",
-    "hash": "sha256-2NuGGCMedcbEMDsEaA+iXBolBYiBeCI0DMYZeG79kPk="
-  },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "6.0.0",
-    "hash": "sha256-49+H/iFwp+AfCICvWcqo9us4CzxApPKC37Q5Eqrw+JU="
-  },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "8.0.0",
-    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
+    "version": "10.0.16",
+    "hash": "sha256-rxEfBB8TSyuS471h0cYhBq3ZVmnhjzffDFeJDBDHBWs="
   },
   {
     "pname": "Microsoft.Bcl.Memory",
@@ -296,8 +201,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "5.9.0-1.26328.17",
-    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
+    "version": "5.9.0",
+    "hash": "sha256-Oh/37B3mV4HUfJxgdC9xY6TpzpwJxwHNggLe2aINSZU="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
@@ -306,8 +211,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "5.9.0",
-    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
+    "version": "5.12.0",
+    "hash": "sha256-D6W+G7XGmrOEyYIECYtRP+b8qP6DDJbBMYQqdhgJo98="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
@@ -316,8 +221,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "5.9.0",
-    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
+    "version": "5.12.0",
+    "hash": "sha256-H2hNtP2hcdo7RxvjQT29G7jOK/lSXPmCaqN6Ws0XGuA="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
@@ -336,38 +241,38 @@
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.14",
-    "hash": "sha256-ISn7Cc7bF8HUlSniBR5cWsJe3nhS4WvSJlvk0WoVZuU="
+    "version": "10.0.15",
+    "hash": "sha256-uCkN9EleygFbz+2KXI/gUY3wSEzs6sTB6Kg5YoEe+K4="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore",
-    "version": "10.0.4",
-    "hash": "sha256-V3Vwl1MtVMRTPo7a9lAgs6UaeMnFV3eEsKnLyPaPMHA="
+    "version": "10.0.16",
+    "hash": "sha256-oiTWRnXit+189aGVJH+EduxKz8QUsLwLfVFhCVrLeIQ="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Abstractions",
-    "version": "10.0.14",
-    "hash": "sha256-MNijMSsCCksBDQPfMFvEVFZbmRJUoZy4l10V+82Ysmo="
+    "version": "10.0.16",
+    "hash": "sha256-HoOARkr14wR9uaLvDM+FYd+LjCdj8bEF23xwOIEXxCA="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Analyzers",
-    "version": "10.0.14",
-    "hash": "sha256-hJePLMTRCBELmZgMaiYK1GC8nJzpSDOLHLDrJIhltRk="
+    "version": "10.0.16",
+    "hash": "sha256-AUFjTaisGYDw1Ra4yBP4AgGj2oG4cL/mAC4MGPvMpvs="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Design",
-    "version": "10.0.14",
-    "hash": "sha256-/PHTATJ/YavLh5SrhJ3nd7WScttUYsTU5wOVa2ibPeY="
+    "version": "10.0.16",
+    "hash": "sha256-6k2TY4EuKKIYsbXg5npGUddvUlwvKOi0qY5nb4OaXlY="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.14",
-    "hash": "sha256-Ra56SY6M7ANJtS07ND72T4rQRWgEEkIJdD9Oow4YY70="
+    "version": "10.0.15",
+    "hash": "sha256-BPJnyfoE/8lXaavf3JY8DeoGGp1H6H2EqKlvHwMB5CE="
   },
   {
     "pname": "Microsoft.EntityFrameworkCore.Relational",
-    "version": "10.0.4",
-    "hash": "sha256-WwGoCwNxDXyqfBvUX9fGa/6X+yiDBuE7hf3csU78+Os="
+    "version": "10.0.16",
+    "hash": "sha256-yu8tfqF+KFDRwXE12gJhee2W+MbWxAoz4JfzWtWVm+w="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -394,6 +299,11 @@
     "version": "6.0.0",
     "hash": "sha256-5tUoqvIsWL5hfmMCpCpBW6V1tw/sMUCwfnm/7Y8LD6M="
   },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.0",
+    "hash": "sha256-9iodXP39YqgxomnOPOxd/mzbG0JfOSXzFoNU3omT2Ps="
+  },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
     "version": "10.0.0",
@@ -401,8 +311,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyModel",
-    "version": "10.0.14",
-    "hash": "sha256-2O39+CABDxPH3+nlb4+6eMuubsQabp/y1UV/Eia95iE="
+    "version": "10.0.16",
+    "hash": "sha256-dqzsslYPPEIyU9zfx24OiFvL1Y1Zukgjh+wuzIZqlpM="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
@@ -424,6 +334,11 @@
     "version": "1.0.0",
     "hash": "sha256-asIXVFsAK7ELd/f+vLwhxYDdazqRTmf+fGJ4WFtcCeo="
   },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.0",
+    "hash": "sha256-BnhgGZc01HwTSxogavq7Ueq4V7iMA3wPnbfRwQ4RhGk="
+  },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "6.0.0",
@@ -505,9 +420,9 @@
     "hash": "sha256-N9EVZbl5w1VnMywGXyaVWzT9lh84iaJ3aD48hIBk1zA="
   },
   {
-    "pname": "MimeKit",
-    "version": "4.18.2",
-    "hash": "sha256-AGBgvj6gFnh8UdBAA5WXJMIB9Tj6Akc0h6I9lGo5IM8="
+    "pname": "MimeKit.Core",
+    "version": "5.1.0",
+    "hash": "sha256-GZDzg2f/NMJawYFiwWP2ismc+mqlNaWpDhEuk/GBsWo="
   },
   {
     "pname": "Mono.TextTemplating",
@@ -516,18 +431,13 @@
   },
   {
     "pname": "NBitcoin",
-    "version": "10.0.17",
-    "hash": "sha256-aUmn6R+diAhVFAA/cmuBIxI++tYPrsX7q4lEei6ikoI="
-  },
-  {
-    "pname": "NBitcoin",
-    "version": "10.0.19",
-    "hash": "sha256-OlwtlVGwzmB5eU/VXfPBeYkg+a2KEvbd3ATTE3UUOls="
+    "version": "10.0.24",
+    "hash": "sha256-H589BWOjDBUzgbevP1e6Nix1mEHUMlg0StgWJgk6WYk="
   },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "6.0.11",
-    "hash": "sha256-NKQypNarm9nE3sU3eXJiMR5OHb+i1I71w3VhsjUcETY="
+    "version": "6.0.14",
+    "hash": "sha256-ASVl9FCxBJbXq6Da7Km156Swrojv+aV5aGDTxtA+pS4="
   },
   {
     "pname": "NBitpayClient",
@@ -536,8 +446,8 @@
   },
   {
     "pname": "NBXplorer.Client",
-    "version": "5.0.12",
-    "hash": "sha256-SS687mU+qfWCEnGtif4RTur77V/cfvn6nrRiSx2v0cg="
+    "version": "5.0.13",
+    "hash": "sha256-v1NQRlWl9G4CxmPUQWGylncQIh6+gi95p51fpQrMv60="
   },
   {
     "pname": "NETStandard.Library",
@@ -601,13 +511,13 @@
   },
   {
     "pname": "Npgsql",
-    "version": "10.0.3",
-    "hash": "sha256-ddCXCSOoyfy7035OvnL+4LEDYqHjZyPoZ3ffG2coMW0="
+    "version": "10.0.4",
+    "hash": "sha256-PvITSjbXqZo7LYlE2Hb5wZxowCrHrFzl9IJ5DS8yULU="
   },
   {
     "pname": "Npgsql.EntityFrameworkCore.PostgreSQL",
-    "version": "10.0.3",
-    "hash": "sha256-2ImviEfJ21Dk7pjLJRFCndi5fqDLOl4gkmtGxH3O48Q="
+    "version": "10.0.4",
+    "hash": "sha256-jUUnfTzXGwkBPzfiA/xWlzZ1s18pw6VXABfn0O99NqY="
   },
   {
     "pname": "NSec.Cryptography",
@@ -616,8 +526,8 @@
   },
   {
     "pname": "QRCoder",
-    "version": "1.8.1",
-    "hash": "sha256-0/5cgMdCtqLvijFzTAZgDi1nSAapfzb0r5ew0ocd4wk="
+    "version": "1.9.0",
+    "hash": "sha256-VV9kfPLMXuedGumCPqVZy1Hnr2uPKqX69myxX1X9WeQ="
   },
   {
     "pname": "runtime.any.System.Collections",
@@ -706,8 +616,8 @@
   },
   {
     "pname": "Serilog",
-    "version": "4.4.0",
-    "hash": "sha256-tP4X06ThcDVL6XXtYIhdJyxn4uL9jLL0s3DRO6HNQk8="
+    "version": "4.4.2",
+    "hash": "sha256-PRJF4Cs+BwjuNDGCATXFXcnFv5Dk2fBh8E+q2eQ/4l0="
   },
   {
     "pname": "Serilog.AspNetCore",
@@ -746,8 +656,8 @@
   },
   {
     "pname": "Serilog.Sinks.File",
-    "version": "7.0.0",
-    "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
+    "version": "8.0.0",
+    "hash": "sha256-5O5eKLCH3AUBK9B0C4fRBEgbUjFFKSKQw7mQbzQaETs="
   },
   {
     "pname": "SocketIO.Core",
@@ -769,21 +679,11 @@
     "version": "3.1.2",
     "hash": "sha256-1AYJeHxu4Aimg/MbSn20d2O9KS1LOFD7L6oWJuCousk="
   },
-  {
-    "pname": "System.ClientModel",
-    "version": "1.8.0",
-    "hash": "sha256-ZWVhuw3IRk9rZXkXERhesEET2KMMzHjUH/HDI288WK8="
-  },
   {
     "pname": "System.CodeDom",
     "version": "6.0.0",
     "hash": "sha256-uPetUFZyHfxjScu5x4agjk9pIhbCkt5rG4Axj25npcQ="
   },
-  {
-    "pname": "System.CodeDom",
-    "version": "7.0.0",
-    "hash": "sha256-7IPt39cY+0j0ZcRr/J45xPtEjnSXdUJ/5ai3ebaYQiE="
-  },
   {
     "pname": "System.Collections",
     "version": "4.0.11",
@@ -859,26 +759,11 @@
     "version": "4.1.0",
     "hash": "sha256-V6oyQFwWb8NvGxAwvzWnhPxy9dKOfj/XBM3tEC5aHrw="
   },
-  {
-    "pname": "System.IO.Hashing",
-    "version": "10.0.1",
-    "hash": "sha256-k8EHcxnLitXo0CxoDZAxFmUlJJdKZVsZJ2+9zDMYB94="
-  },
   {
     "pname": "System.Linq",
     "version": "4.1.0",
     "hash": "sha256-ZQpFtYw5N1F1aX0jUK3Tw+XvM5tnlnshkTCNtfVA794="
   },
-  {
-    "pname": "System.Management",
-    "version": "7.0.2",
-    "hash": "sha256-bJ21ILQfbHb8mX2wnVh7WP/Ip7gdVPIw+BamQuifTVY="
-  },
-  {
-    "pname": "System.Memory.Data",
-    "version": "8.0.1",
-    "hash": "sha256-cxYZL0Trr6RBplKmECv94ORuyjrOM6JB0D/EwmBSisg="
-  },
   {
     "pname": "System.Private.Uri",
     "version": "4.0.1",
@@ -921,13 +806,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.13",
-    "hash": "sha256-VO0kV46tNLW1DSWQhCQ0MvEXM+J1S4sZbnmdNBjTBKc="
-  },
-  {
-    "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.14",
-    "hash": "sha256-k1RCkYhTIV19QLXvWUCnZKQ4f0+YVK4nAJLjSSxQ2aI="
+    "version": "10.0.16",
+    "hash": "sha256-FYReWMF2Zkjblj3RMLAjAmiH5bqiFLx731HSjjLzkwU="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
@@ -944,39 +824,14 @@
     "version": "4.0.11",
     "hash": "sha256-mob1Zv3qLQhQ1/xOLXZmYqpniNUMCfn02n8ZkaAhqac="
   },
+  {
+    "pname": "System.Threading.Channels",
+    "version": "11.0.0",
+    "hash": "sha256-8z5IhCoQFKDKLvuYXSZgiexqeYTy6uAljV5Fr+7sRVo="
+  },
   {
     "pname": "System.Threading.Tasks",
     "version": "4.0.11",
     "hash": "sha256-5SLxzFg1df6bTm2t09xeI01wa5qQglqUwwJNlQPJIVs="
-  },
-  {
-    "pname": "TwentyTwenty.Storage",
-    "version": "3.0.0",
-    "hash": "sha256-SbCDp548vgIBKNii/MTk4HMqZXoPg6j13aSmq8qH+m8="
-  },
-  {
-    "pname": "TwentyTwenty.Storage.Amazon",
-    "version": "3.0.0",
-    "hash": "sha256-OouY0eCAGFMUP26qSGKJLhyg9hWrnEV00RJ4kBqYqGo="
-  },
-  {
-    "pname": "TwentyTwenty.Storage.Azure",
-    "version": "3.0.0",
-    "hash": "sha256-7HJOzwimsHSRJfi186ko7tnwG7W53kkp02P1Tq58k8o="
-  },
-  {
-    "pname": "TwentyTwenty.Storage.Google",
-    "version": "3.0.0",
-    "hash": "sha256-hLYy8VM7UaAoOlMsx55bbDNYEu32fP82w2O+8SU2x8o="
-  },
-  {
-    "pname": "TwentyTwenty.Storage.Local",
-    "version": "3.0.0",
-    "hash": "sha256-l5Xgk3Y+aYM2xRu6SaOZTaeivIb/5BwxxL0Iu4fgqsU="
-  },
-  {
-    "pname": "YamlDotNet",
-    "version": "18.1.0",
-    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
   }
 ]
diff --git a/pkgs/by-name/bt/btcpayserver/package.nix b/pkgs/by-name/bt/btcpayserver/package.nix
index 3fd81f077182..52f3d294b954 100644
--- a/pkgs/by-name/bt/btcpayserver/package.nix
+++ b/pkgs/by-name/bt/btcpayserver/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "btcpayserver";
-  version = "2.4.7";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "btcpayserver";
     tag = "v${version}";
-    hash = "sha256-8yVWNpxwXE4yDBX0aN2OgJkrJGBfKgj75pFletRtL7E=";
+    hash = "sha256-P9yAliCEhMzm4SXaE+Ob8ra8bs25sbOKolaEkneHgpk=";
   };
 
   projectFile = "BTCPayServer/BTCPayServer.csproj";
