From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicati: 2.3.0.4 -> 2.4.0.1
Date: Thu, 08 Oct 2026 16:26:44 +0000
Message-ID: <571793.patch.01276eb671f0@nixpkgs.nixlore.dev>
In-Reply-To: <571793@nixpkgs.nixlore.dev>
References: <571793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571793/commits/01276eb671f033fa3ec47d3b7b50e8868271a77f
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicati/deps.json   | 579 ++++++++++++++++----------
 pkgs/by-name/du/duplicati/package.nix |  91 ++--
 pkgs/by-name/du/duplicati/update.sh   |  89 ++--
 3 files changed, 465 insertions(+), 294 deletions(-)

diff --git a/pkgs/by-name/du/duplicati/deps.json b/pkgs/by-name/du/duplicati/deps.json
index 72e5400097aa..66256e591eb6 100644
--- a/pkgs/by-name/du/duplicati/deps.json
+++ b/pkgs/by-name/du/duplicati/deps.json
@@ -26,13 +26,13 @@
   },
   {
     "pname": "Avalonia",
-    "version": "12.0.2",
-    "hash": "sha256-Ht2h4cBtnVhrk9VWsHDOEvU1wd/y80CxMDWn8W0lHKk="
+    "version": "12.1.1",
+    "hash": "sha256-GTv2rouQKTrLcryoodYujka0YKSFJ/Xx8Y9ikHPZ130="
   },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.25547.20250602",
-    "hash": "sha256-LE/lENAHptmz6t3T/AoJwnhpda+xs7PqriNGzdcfg8M="
+    "version": "2.1.27548.20260419",
+    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
   },
   {
     "pname": "Avalonia.BuildServices",
@@ -46,8 +46,8 @@
   },
   {
     "pname": "Avalonia.Desktop",
-    "version": "12.0.2",
-    "hash": "sha256-ydFDRX0zTEtJJzjn+TTpcSYL49xBJ3vFi9v3NSOyPww="
+    "version": "12.1.1",
+    "hash": "sha256-b7yunwfT7+hBPzW3hh+PX6s8sYpVfIpum7QxPiUNQAA="
   },
   {
     "pname": "Avalonia.Diagnostics",
@@ -56,23 +56,23 @@
   },
   {
     "pname": "Avalonia.FreeDesktop",
-    "version": "12.0.2",
-    "hash": "sha256-raEQGX8Vwr+c7W5SzkEZ/phEEs/a5N0xeUfAWKEpl6A="
+    "version": "12.1.1",
+    "hash": "sha256-w61F1fA/RZdT25xtJWRes2SEYS1ixc797cUOfRu4tmM="
   },
   {
     "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.0.2",
-    "hash": "sha256-5AQPlWW6g7G6pm7qI8RHR/MQ45VGd7iAFWseXUitIVI="
+    "version": "12.1.1",
+    "hash": "sha256-c+B2eV5v/gZgBZqj4Z1QeJbHgyPJEenyFCutiQBUwRU="
   },
   {
     "pname": "Avalonia.HarfBuzz",
-    "version": "12.0.2",
-    "hash": "sha256-FUYKVfweWiFix+LJZt9scI7HYiIl3C+8j9K0/yKsOIE="
+    "version": "12.1.1",
+    "hash": "sha256-7lChqcimsELWLlx3J1VhHJq3V0AoZ5iSHstZrT7ItBA="
   },
   {
     "pname": "Avalonia.Native",
-    "version": "12.0.2",
-    "hash": "sha256-E1uQvsvnVBIyzAyV3803LXMpitPvaoJezCedz6ZeV1A="
+    "version": "12.1.1",
+    "hash": "sha256-1VfWF3vFifgBiuM1LV6v6s6Dbh0uUQ+CHL3PxmtWlVI="
   },
   {
     "pname": "Avalonia.Remote.Protocol",
@@ -81,18 +81,18 @@
   },
   {
     "pname": "Avalonia.Remote.Protocol",
-    "version": "12.0.2",
-    "hash": "sha256-19hc0GSsa9JujiZlHxLKn7x6fUjAeJSH3lO43hL0bD0="
+    "version": "12.1.1",
+    "hash": "sha256-Ewx9x7XsVrmv3Z2TkqVzTASxloSijLftrkYB9YK5MBE="
   },
   {
     "pname": "Avalonia.Skia",
-    "version": "12.0.2",
-    "hash": "sha256-ZzNoO/8/SYG4xN0RmPz9AC6N1RtPTnSaTVrQ0+NNvGU="
+    "version": "12.1.1",
+    "hash": "sha256-9oPb5fXc395iy4vuDMdeO5vsldn5JHlso2J72ov6TyU="
   },
   {
     "pname": "Avalonia.Themes.Fluent",
-    "version": "12.0.2",
-    "hash": "sha256-H8AXau1gV8m33lKYrSzxp0GDmoCuyx7+B93gTfcpXXU="
+    "version": "12.1.1",
+    "hash": "sha256-YnRV5nn276iYP7PfbX+u9K3xpD3RX4jN80K3rvHEbbQ="
   },
   {
     "pname": "Avalonia.Themes.Simple",
@@ -101,38 +101,33 @@
   },
   {
     "pname": "Avalonia.Win32",
-    "version": "12.0.2",
-    "hash": "sha256-yHcePPF2tKc9oussntmAr/4LX3FEkGRRFuzdmlE+NHQ="
+    "version": "12.1.1",
+    "hash": "sha256-4jzrk/5p3/WF6/ZyaI07TL4O4HM8NnjaHk71H7H6GUw="
   },
   {
     "pname": "Avalonia.X11",
-    "version": "12.0.2",
-    "hash": "sha256-not3Qv87nbN6Bi8sE49WKDSNzUTISBdcNR3rcFqgwHE="
+    "version": "12.1.1",
+    "hash": "sha256-/D2+LG3fiOeKprFV82EMzNoKfxSXfh3pDvb+MzNl4Kg="
   },
   {
     "pname": "AWSSDK.Core",
-    "version": "4.0.0.21",
-    "hash": "sha256-BGEZpLIiZYe64uiULb/+VoD94DBVDDIRuoKjHCiEekQ="
+    "version": "4.0.100.3",
+    "hash": "sha256-iKxttK7J4LPFuQIDmhQptY49UJSm8BgzgSHKyJIAqcQ="
   },
   {
     "pname": "AWSSDK.Core",
-    "version": "4.0.3.17",
-    "hash": "sha256-cZKbx9QBDzhmdBz00agtlX8p6R3wUHrsF4UFV52JWLs="
-  },
-  {
-    "pname": "AWSSDK.Core",
-    "version": "4.0.3.3",
-    "hash": "sha256-R0+MXSzeuC8BonHwnZTUiYy7/d2d4O+GutJIOScpJEY="
+    "version": "4.0.100.5",
+    "hash": "sha256-O0z/jD2Wkf0bQVJkf4+UOTWgaJatjK5gEguSsjH8jgM="
   },
   {
     "pname": "AWSSDK.IdentityManagement",
-    "version": "4.0.2.6",
-    "hash": "sha256-eauE658ihHIF6NP9p0Mb+4Myo8qH95FrMNbeFieQjNo="
+    "version": "4.0.100.4",
+    "hash": "sha256-UhpjAKZQ/N7Bqe3qrX7/9HNlJkMmL7thYBl1s/Tk47U="
   },
   {
     "pname": "AWSSDK.S3",
-    "version": "4.0.6.4",
-    "hash": "sha256-Dr6R1X+S1swIiWRFzf+cnXHcXYI5Si9JuWtCM6Qp9VM="
+    "version": "4.0.100.3",
+    "hash": "sha256-+wRP5Bz5WLiTA/nqGpVVQlWvKwCK2ruNuial0jKWddw="
   },
   {
     "pname": "AWSSDK.SecretsManager",
@@ -141,8 +136,8 @@
   },
   {
     "pname": "AWSSDK.SecretsManager",
-    "version": "4.0.4.9",
-    "hash": "sha256-BuUzmYRyavpA8LTK8D2y6G8bOwP1h/rjAEuaCqw+cgM="
+    "version": "4.0.100.3",
+    "hash": "sha256-goczWqSDt9qZYR0STeOiItidKBKkTc5G0vb85MjMpt4="
   },
   {
     "pname": "AWSSDK.SecretsManager.Caching",
@@ -151,44 +146,49 @@
   },
   {
     "pname": "Azure.Core",
-    "version": "1.44.1",
-    "hash": "sha256-0su/ylZ68+FDZ6mgfp3qsm7qpfPtD5SW75HXbVhs5qk="
+    "version": "1.53.0",
+    "hash": "sha256-zipwAcBBWNCb1uV3tUWOIwwQfYYeuEAWv1P8agCyqG8="
   },
   {
     "pname": "Azure.Core",
-    "version": "1.46.2",
-    "hash": "sha256-vgSB95UVbZm+7a5h6WT82RysuWhBIhicM47b73DOjS4="
+    "version": "1.54.0",
+    "hash": "sha256-KPepgXUcA7KTF3W6nm+xSzZuv9h1GzZ80KD6ssUXI6Y="
   },
   {
     "pname": "Azure.Core",
-    "version": "1.49.0",
-    "hash": "sha256-ZLd8vl1QNHWYMOAx/ciDUNNfMGu2DFIfw37+FwiGI/4="
+    "version": "1.55.0",
+    "hash": "sha256-6lPqo+pNn0R1JOhlfg7KwD33Do43y2e1hxK0gX6fvhU="
   },
   {
     "pname": "Azure.Identity",
-    "version": "1.17.0",
-    "hash": "sha256-ewFwqmJ6XKezk2f0xwX2CRKpeBfHFaLg+XbrPJxhc0Q="
+    "version": "1.21.0",
+    "hash": "sha256-R3EuEfUBaqVWF7QzC4lD5O8fsfmHW7tYV66fyu7leg0="
   },
   {
     "pname": "Azure.Security.KeyVault.Secrets",
-    "version": "4.8.0",
-    "hash": "sha256-/hM35v8wgHTTmT1H9bPokfScfpwVE5lVBHNVgYGqZcQ="
+    "version": "4.11.0",
+    "hash": "sha256-JarKGrvdgg7SY1XsDkoA83GXUTqkojViTSGsa+4BhQA="
   },
   {
     "pname": "Azure.Storage.Blobs",
-    "version": "12.24.1",
-    "hash": "sha256-k9NgUaowtxiYMAY7OQj0wlbA9HrHa6jWvddsAzf9gXk="
+    "version": "12.29.1",
+    "hash": "sha256-HS2cuBeV3gK9H7tJncOnj8PJ6+rs7PLwUIEuaAtUmwk="
   },
   {
     "pname": "Azure.Storage.Common",
-    "version": "12.23.0",
-    "hash": "sha256-DAMzFlls76hH5jtXtU89SvbQWhhELaQq+PfG4SK7W+Q="
+    "version": "12.28.0",
+    "hash": "sha256-I1LbKRdd9OLXZRP4jsp3A4WiI4ZVrEA640wqcPry81c="
   },
   {
     "pname": "BouncyCastle.Cryptography",
     "version": "2.6.2",
     "hash": "sha256-Yjk2+x/RcVeccGOQOQcRKCiYzyx1mlFnhS5auCII+Ms="
   },
+  {
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
+  },
   {
     "pname": "CoCoL",
     "version": "1.8.4",
@@ -231,8 +231,8 @@
   },
   {
     "pname": "FluentFTP",
-    "version": "52.1.0",
-    "hash": "sha256-JO8EVxemaN9LnD55KOCBypsRpnpQzhcpKEgGcJu3XGg="
+    "version": "54.2.0",
+    "hash": "sha256-IO8TJGg0hhgTyjiY9TpPdo0Kvuznev6KIB2IGRB0O4Y="
   },
   {
     "pname": "Glob",
@@ -259,11 +259,6 @@
     "version": "4.8.0",
     "hash": "sha256-VSkP/9z3TB/o6NWUSFw3FfnQyHQP0vUILK5H11VOXuU="
   },
-  {
-    "pname": "Google.Apis",
-    "version": "1.67.0",
-    "hash": "sha256-lPOFFIxWjXhyuC9SX+eXAC0RwTMGftJyHOUIaB8FZlk="
-  },
   {
     "pname": "Google.Apis",
     "version": "1.68.0",
@@ -276,19 +271,14 @@
   },
   {
     "pname": "Google.Apis",
-    "version": "1.70.0",
-    "hash": "sha256-pa/BLxHH0pMKmrfEX54/qQRovdf1/Fs97hdg5tLSJ9c="
+    "version": "1.75.0",
+    "hash": "sha256-aenTIlvXuGLLyx2MIEsw6Mwuo2HtlKQkFR1FrMNOvlc="
   },
   {
     "pname": "Google.Apis.Admin.Directory.directory_v1",
     "version": "1.68.0.3428",
     "hash": "sha256-1n3/yna7J1PZvMCjhRqJ1GPLzn0xPM5b/y5ewxPGOnE="
   },
-  {
-    "pname": "Google.Apis.Auth",
-    "version": "1.67.0",
-    "hash": "sha256-94oqqO/ANVpmnfNxBNzub8MRAfW2mO5lMCdGRFeRtGs="
-  },
   {
     "pname": "Google.Apis.Auth",
     "version": "1.68.0",
@@ -301,19 +291,14 @@
   },
   {
     "pname": "Google.Apis.Auth",
-    "version": "1.70.0",
-    "hash": "sha256-khwUg91urKIN8w8OsemVT2YaQcprsFYwCBoP4A0gaNg="
+    "version": "1.75.0",
+    "hash": "sha256-c109hW1d9UCLgjvrzGrwDHMSJE6CDVC0oVRiwNIGZW0="
   },
   {
     "pname": "Google.Apis.Calendar.v3",
     "version": "1.68.0.3430",
     "hash": "sha256-Rv73SHF0Ii5Xt5kPm5xLJnNSDIFZZ7Ex+jILAnyCeG0="
   },
-  {
-    "pname": "Google.Apis.Core",
-    "version": "1.67.0",
-    "hash": "sha256-Ton1HRZ9C0yhT2g6+4Iv4EGEyVuYbAtRd1s8hunyVns="
-  },
   {
     "pname": "Google.Apis.Core",
     "version": "1.68.0",
@@ -326,8 +311,8 @@
   },
   {
     "pname": "Google.Apis.Core",
-    "version": "1.70.0",
-    "hash": "sha256-Q+qXXU5yB3I1iJIWguORmyPBEtCryL79xT6HG7cp9Ag="
+    "version": "1.75.0",
+    "hash": "sha256-NpdxpoTgHBXtT1avkf+tbTXQ/yhrGHUwSPBALgiVVNk="
   },
   {
     "pname": "Google.Apis.Drive.v3",
@@ -406,8 +391,8 @@
   },
   {
     "pname": "Handlebars.Net",
-    "version": "2.1.6",
-    "hash": "sha256-NHYBsscfLmPXH9uU2dKM+NWGmVuWXtXx94D8FuvLgkA="
+    "version": "2.4.3",
+    "hash": "sha256-9W+5LL+eNxwR1GOW1kYxMITMjp3PdcvgXh5Zbvi5/6M="
   },
   {
     "pname": "HarfBuzzSharp",
@@ -436,8 +421,8 @@
   },
   {
     "pname": "jose-jwt",
-    "version": "5.2.0",
-    "hash": "sha256-19gVfzYRhc9NmfQWNldcuVy5L/F3mdmS+jo/5FEh2hA="
+    "version": "5.3.0",
+    "hash": "sha256-xvJyBxSolfVKcFdSSnEPYc03LSXmkR/i8yughmQA95Q="
   },
   {
     "pname": "JsonSignature",
@@ -446,14 +431,24 @@
   },
   {
     "pname": "MailKit",
-    "version": "4.16.0",
-    "hash": "sha256-4yyFxq8pJVTIgAJkyAYcuV2+/ZirENgUSk1OSD/gKIo="
+    "version": "4.17.0",
+    "hash": "sha256-LGruedMrHrI0AXHcXOFxsYP2awwPbrC9Q41AeQk4+9U="
   },
   {
     "pname": "MegaApiClient",
     "version": "1.10.4",
     "hash": "sha256-UynKV5naBwxzgcJ8DwrsIeXSefLfjAh1P/FxaZrgfBI="
   },
+  {
+    "pname": "MessagePack",
+    "version": "2.5.302",
+    "hash": "sha256-Dx/ofFClAvm+7NhI4k1OjNMIYAksRJcnFtmP0wPrgZ0="
+  },
+  {
+    "pname": "MessagePack.Annotations",
+    "version": "2.5.302",
+    "hash": "sha256-4RIgRR1NctocYHAqzVqjEG/Xw/qNev/d4erkUNQHVbI="
+  },
   {
     "pname": "Meziantou.Framework.Win32.CredentialManager",
     "version": "1.7.4",
@@ -461,8 +456,8 @@
   },
   {
     "pname": "MicroCom.Runtime",
-    "version": "0.11.4",
-    "hash": "sha256-hd13T4Z9DsF1Sb56bS+SDpWjksJVzb4m/Kp37jaUhkU="
+    "version": "0.11.6",
+    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
   },
   {
     "pname": "Microsoft.ApplicationInsights",
@@ -471,23 +466,33 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
-    "version": "10.0.0",
-    "hash": "sha256-VJREi/phDmn2toJiTvyFbUO0qXG/Ef4QtbeVHLNJNw0="
+    "version": "10.0.10",
+    "hash": "sha256-InlppfBBGMh+A3MykdSkqKNWjdU3v2UJ+RfyQcElaz0="
   },
   {
     "pname": "Microsoft.AspNetCore.HostFiltering",
     "version": "2.3.0",
     "hash": "sha256-WLsann5Ip5/yPRJsmcQnMGameVmv3AzeNH51UOXD0CY="
   },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "10.0.3",
+    "hash": "sha256-+wTcmczUD1qSnnWZ1miijr62/glcRbNWRpEZh/OBU2g="
+  },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
     "version": "6.0.0",
     "hash": "sha256-49+H/iFwp+AfCICvWcqo9us4CzxApPKC37Q5Eqrw+JU="
   },
   {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "8.0.0",
-    "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
+    "pname": "Microsoft.Bcl.Cryptography",
+    "version": "10.0.2",
+    "hash": "sha256-+OYtcWsd1qZcEXadYeA4t6+pyADg1APQCxpKUtP002M="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
+    "version": "4.14.0",
+    "hash": "sha256-f7svtnkq4xLTjGVj6kNZ1ZGFCV/RESsM+GJZmEpezh4="
   },
   {
     "pname": "Microsoft.CodeCoverage",
@@ -496,13 +501,13 @@
   },
   {
     "pname": "Microsoft.Data.Sqlite",
-    "version": "9.0.4",
-    "hash": "sha256-OpXP5kIG1F82oYxvc+CkW0a27kU31+ZjvrIyZeCi3d8="
+    "version": "10.0.10",
+    "hash": "sha256-qdgzrj40CBsW8pSK4HVJkkzbHEnatcebqC3Wk7s7mG8="
   },
   {
     "pname": "Microsoft.Data.Sqlite.Core",
-    "version": "9.0.4",
-    "hash": "sha256-OJs5gZSKnmDabm6UehVhzYFtsgEmScyNrzbQ+ojiRoI="
+    "version": "10.0.10",
+    "hash": "sha256-3V/GKbhFgeW2ox2dbRGGmXztctnqYrgl8c8KvHar5pU="
   },
   {
     "pname": "Microsoft.Extensions.ApiDescription.Server",
@@ -511,8 +516,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-IciARPnXx/S6HZc4t2ED06UyUwfZI9LKSzwKSGdpsfI="
+    "version": "10.0.11",
+    "hash": "sha256-hhLHPCS06OOGQMlQT3KXU7x5dSp6BN48njsGY/aOFqA="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
@@ -521,8 +526,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
-    "version": "10.0.0",
-    "hash": "sha256-AMgDSm1k6q0s17spGtyR5q8nAqUFDOxl/Fe38f9M+d4="
+    "version": "10.0.11",
+    "hash": "sha256-1LXlZK3RnwIxdFqG+8BH0+lc7NhKjA99xN2fe/nIq2I="
   },
   {
     "pname": "Microsoft.Extensions.Caching.Memory",
@@ -531,8 +536,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.0",
-    "hash": "sha256-MsLskVPpkCvov5+DWIaALCt1qfRRX4u228eHxvpE0dg="
+    "version": "10.0.11",
+    "hash": "sha256-hhXsutV4pzMdy8CCG12Pqh4jV/emiQsuWUl1WpClZOs="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -541,8 +546,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-GcgrnTAieCV7AVT13zyOjfwwL86e99iiO/MiMOxPGG0="
+    "version": "10.0.11",
+    "hash": "sha256-gx/afsc4v9zRAUPsiySt6BcZVSMc9QJE4vqJMQpiOPk="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-OfcPeDv7RJvvv7ns+wCMAQCdG/He2KtxV6MRlwvp35I="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -551,8 +561,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.0",
-    "hash": "sha256-YSiWoA3VQR22k6+bSEAUqeG7UDzZlJfHWDTubUO5V8U="
+    "version": "10.0.11",
+    "hash": "sha256-qcSKa+uJdahahMucYIIUO1pg/zrlsHlK1kg/lWHP/qo="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
@@ -561,8 +571,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.0",
-    "hash": "sha256-LYm9hVlo/R9c2aAKHsDYJ5vY9U0+3Jvclme3ou3BtvQ="
+    "version": "10.0.11",
+    "hash": "sha256-xuwGge8n7OjS+uS85QiR0LdDORIJ1gm6w3hMXtvuWj8="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -576,8 +586,18 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-9iodXP39YqgxomnOPOxd/mzbG0JfOSXzFoNU3omT2Ps="
+    "version": "10.0.11",
+    "hash": "sha256-5PZeQgWmVo8K+7GgKEVAd6xcn+3XVNVzT4cg/DBtjqY="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-ShB94jEtsq5X5r6xDZQ+wotZYG3OPKOCHNGy4B7NVFs="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "10.0.8",
+    "hash": "sha256-HV30fu+lF/GYkeVP+Yq/EU1FzgdMqwqlepCpvxUgugE="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -606,23 +626,38 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.0",
-    "hash": "sha256-o7QkCisEcFIh227qBUfWFci2ns4cgEpLqpX7YvHGToQ="
+    "version": "10.0.11",
+    "hash": "sha256-cWitHAjZLDzvSzli/C9+BfD7PDSL4c2HzwVdvj/t6PU="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-cix7QxQ/g3sj6reXu3jn0cRv2RijzceaLLkchEGTt5E="
+    "version": "10.0.11",
+    "hash": "sha256-JSjnETAdUU/8ymeWP1OKoXu5sS5COEqwQR4OpiUnavI="
+  },
+  {
+    "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-JglKtC6+jfiggRUU5AXC6mR0cW1t3M33wR7WXKyJjBs="
+  },
+  {
+    "pname": "Microsoft.Extensions.FileProviders.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-uWAZh/RdMEiwTM2311KlDKK2LBo81tIYXPTUzJXbceA="
+  },
+  {
+    "pname": "Microsoft.Extensions.Hosting.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-d8zXyTfgVdok+Cgg5EC04DH4iPQtLxlU9CsGy5+dr6s="
   },
   {
     "pname": "Microsoft.Extensions.Http",
-    "version": "10.0.0",
-    "hash": "sha256-gnsO9erEi7xLS3QwYukcrzPDpcUgRkNFnGzPARHVjrs="
+    "version": "10.0.11",
+    "hash": "sha256-eC2HIHZ1JcnO6caUoVENxwjF5eTdk2LhdgCydHSQ0Hs="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.0",
-    "hash": "sha256-P+zPAadLL63k/GqK34/qChqQjY9aIRxZfxlB9lqsSrs="
+    "version": "10.0.11",
+    "hash": "sha256-K8MjBeYsxUdOyY5+QryOojGfc4AkE/FHqrx5MxSuZhU="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -636,8 +671,18 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.0",
-    "hash": "sha256-BnhgGZc01HwTSxogavq7Ueq4V7iMA3wPnbfRwQ4RhGk="
+    "version": "10.0.11",
+    "hash": "sha256-HdUH2q55lbAwMswMdQjX01DrgaxegtbyMo4VYezhB1o="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.3",
+    "hash": "sha256-lIStSIPTxaoCRoUBHsBPXZbuVj5io02390Wkyepyflw="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "10.0.8",
+    "hash": "sha256-VruWNhGycjxU2+BxiE++Aw2Tzv50lARcslDp66ImCDE="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -686,8 +731,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.0",
-    "hash": "sha256-j5MOqZSKeUtxxzmZjzZMGy0vELHdvPraqwTQQQNVsYA="
+    "version": "10.0.11",
+    "hash": "sha256-djBqHYNsYC427UNbkyBo9x9lAtX2Ls460ixdRrSdMa8="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "10.0.3",
+    "hash": "sha256-KDYaVBSdNEuhs3U164RV0n20cjwrpi7uI71B0j/UFsA="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -706,8 +756,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.0",
-    "hash": "sha256-XGAs5DxMvWnmjX8dqRwKY0vsuS40SHvsfJqB1rO4L7k="
+    "version": "10.0.11",
+    "hash": "sha256-sx6aAZ3i7yZVIzqVcs+W8zT1V/nEua/ZwfnHRJX2Nxo="
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
@@ -716,8 +766,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.0",
-    "hash": "sha256-Dup08KcptLjlnpN5t5//+p4n8FUTgRAq4n/w1s6us+I="
+    "version": "10.0.11",
+    "hash": "sha256-4z+bHf8r4cFzX2VwW3HdZ44yBjZpfhYzlgzkdpbS7o0="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "10.0.3",
+    "hash": "sha256-w0G+IW9kz70ug1BEuJTeS1N7werQhms3gQl6ODzNIpQ="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -736,58 +791,68 @@
   },
   {
     "pname": "Microsoft.Identity.Client",
-    "version": "4.76.0",
-    "hash": "sha256-v5/iulShs0yMHvNoRo/pbDVYu3tOl9Y7kovSKJbgQnc="
+    "version": "4.83.1",
+    "hash": "sha256-WDt1xgK5hdxSYg6cIK5wXtY4/PB+BaT393gNLawzE8A="
   },
   {
     "pname": "Microsoft.Identity.Client.Extensions.Msal",
-    "version": "4.76.0",
-    "hash": "sha256-OCt+XN0tt1URnn0Wh7y19YCNo3ViG5th9HAa6GusFeE="
+    "version": "4.83.1",
+    "hash": "sha256-t4hG5KSzfBfhfZ7dJDBS2wr7v2nnDwRjPs78ZziM/b8="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "6.35.0",
-    "hash": "sha256-bxyYu6/QgaA4TQYBr5d+bzICL+ktlkdy/tb/1fBu00Q="
+    "version": "8.14.0",
+    "hash": "sha256-bkCuz1Wj56N+LHWLvHKLcCtIRqBK+3k5vD2qfB7xXKk="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "8.14.0",
-    "hash": "sha256-bkCuz1Wj56N+LHWLvHKLcCtIRqBK+3k5vD2qfB7xXKk="
+    "version": "8.22.0",
+    "hash": "sha256-7bBFHdYh/nftSX7dodUj17SB0jb2hmumyYihn53kZAw="
   },
   {
     "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "8.14.0",
-    "hash": "sha256-YBXaSWnLgxIQxv+Lwt2aRC20miFguNZbbuTc2Jjq+Ys="
+    "version": "8.22.0",
+    "hash": "sha256-8TW85/8cHUZaQrVb68YYzvF3m6l20acJ+JCOoAP0FRI="
   },
   {
     "pname": "Microsoft.IdentityModel.Logging",
-    "version": "8.14.0",
-    "hash": "sha256-QvCJplLvTGTXZKGbRMccW2hld6oWUhHkneZd+msn9aE="
+    "version": "8.22.0",
+    "hash": "sha256-yUuLjrNf/kqVf1W2txx2GKc0tqM6IqOlcJkno8pVhP8="
   },
   {
     "pname": "Microsoft.IdentityModel.Protocols",
-    "version": "8.0.1",
-    "hash": "sha256-v3DIpG6yfIToZBpHOjtQHRo2BhXGDoE70EVs6kBtrRg="
+    "version": "8.19.2",
+    "hash": "sha256-soADEUQsOp1Hytt1qLo+jOOeq7uy7I7tUOWogXeQXFY="
   },
   {
     "pname": "Microsoft.IdentityModel.Protocols.OpenIdConnect",
-    "version": "8.0.1",
-    "hash": "sha256-ZHKaZxqESk+OU1SFTFGxvZ71zbdgWqv1L6ET9+fdXX0="
+    "version": "8.19.2",
+    "hash": "sha256-uSrN5xlG+SXlxg4NACFU2FSlC3V3hYojdhU8lUc687o="
   },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "8.0.1",
-    "hash": "sha256-beVbbVQy874HlXkTKarPTT5/r7XR1NGHA/50ywWp7YA="
+    "version": "8.19.2",
+    "hash": "sha256-POi3SzcK3+iB3104wXYh3ooVD1GbltwTUf+KMj//UYU="
   },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "8.14.0",
-    "hash": "sha256-ALeMe3AjEy4dazHTBeR1JHMtzm+sqS3RbrjQWoNbuno="
+    "version": "8.22.0",
+    "hash": "sha256-cI3VoDGdlniZL4xsq03h599bDLu+8tlQE9PbbSzhq8k="
   },
   {
     "pname": "Microsoft.IO.RecyclableMemoryStream",
-    "version": "3.0.0",
-    "hash": "sha256-WBXkqxC5g4tJ481sa1uft39LqA/5hx5yOfiTfMRMg/4="
+    "version": "3.0.1",
+    "hash": "sha256-unFg/5EcU/XKJbob4GtQC43Ydgi5VjeBGs7hfhj4EYo="
+  },
+  {
+    "pname": "Microsoft.NET.StringTools",
+    "version": "17.6.3",
+    "hash": "sha256-H2Qw8x47WyFOd/VmgRmGMc+uXySgUv68UISgK8Frsjw="
+  },
+  {
+    "pname": "Microsoft.NET.StringTools",
+    "version": "18.4.0",
+    "hash": "sha256-uyHzUxlqdLe1QnDp4LNeANJcrSm/9zuxQyVcjUZNyAM="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
@@ -796,8 +861,8 @@
   },
   {
     "pname": "Microsoft.OpenApi",
-    "version": "2.3.0",
-    "hash": "sha256-nfg+g85wy5q1dnRnCYXrINogyspNNTKr9Jd6bj7tXXM="
+    "version": "2.7.5",
+    "hash": "sha256-oYeR/8toy23G+YbVWfJUdMHPKdbfaYU2+0sQ9TIX0yA="
   },
   {
     "pname": "Microsoft.Testing.Extensions.Telemetry",
@@ -839,25 +904,60 @@
     "version": "17.14.1",
     "hash": "sha256-1cxHWcvHRD7orQ3EEEPPxVGEkTpxom1/zoICC9SInJs="
   },
+  {
+    "pname": "Microsoft.Toolkit.Uwp.Notifications",
+    "version": "7.1.3",
+    "hash": "sha256-sygTmtEBzLgQ6dh0Hpq/Cz9x+dcDl73+9maOvZvNbF4="
+  },
   {
     "pname": "Microsoft.VisualStudio.Threading",
     "version": "16.3.52",
     "hash": "sha256-FqNJQb3Wb9J80Im7PrySPSv6zBnD/SVV5hbFpSBiE5E="
   },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "17.13.61",
+    "hash": "sha256-OhXEAuF9PZAkZuHqHwdVODLjA/rIMqmD7nXJfVAQWA8="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "17.14.15",
+    "hash": "sha256-o15PJKoIqyfgP2jqybgkydc8bKVZUpCCcrPR05rO7k4="
+  },
   {
     "pname": "Microsoft.VisualStudio.Validation",
     "version": "15.3.15",
     "hash": "sha256-Oak+dVXUSIIHNle8a9OliVq6Qoz5BVmz7JtCFmkWeew="
   },
+  {
+    "pname": "Microsoft.VisualStudio.Validation",
+    "version": "17.13.22",
+    "hash": "sha256-ArINoBy7Q8bTCVPM9/y8MH0pe8TkhaYrH9PjrZijnY0="
+  },
+  {
+    "pname": "Microsoft.VisualStudio.Validation",
+    "version": "17.8.8",
+    "hash": "sha256-sB8GLRiJHX3Py7qeBUnUANiDWhyPtISon6HQs+8wKms="
+  },
   {
     "pname": "Microsoft.Win32.SystemEvents",
     "version": "10.0.0",
     "hash": "sha256-p0rfcBwM6pkVY+G49ujVcHwwFgrEq46FGPpGFOg0H5w="
   },
+  {
+    "pname": "Microsoft.Windows.SDK.NET.Ref",
+    "version": "10.0.17763.57",
+    "hash": "sha256-zlqlDMcjBqA8pXPhh5vuYBwc5u4622orITqeECn1xps="
+  },
+  {
+    "pname": "Microsoft.WindowsDesktop.App.Ref",
+    "version": "10.0.12",
+    "hash": "sha256-omruH9MPqONFT43CGi3/ZDuw8UkqIp0kZhTfq/CMr4k="
+  },
   {
     "pname": "MimeKit",
-    "version": "4.16.0",
-    "hash": "sha256-yWGXVm+EHvBSsZlVHdWdD+rVwdf/5hHxsUfJMSd2Afo="
+    "version": "4.17.0",
+    "hash": "sha256-GpWv+8shoprshuPNB+H+C5saffiKQ6Pek3zhLUGklRo="
   },
   {
     "pname": "Minio",
@@ -869,6 +969,16 @@
     "version": "7.1.0-final.1.21458.1",
     "hash": "sha256-tm3niOm4OFCe/kL5M5zwCZgfHEaPtmDqsOLN6GExYHs="
   },
+  {
+    "pname": "Nerdbank.MessagePack",
+    "version": "1.2.4",
+    "hash": "sha256-6Cb01QAHuSTVstpcx6aVVpcJEn5kIUa3OgUZmAIh70Q="
+  },
+  {
+    "pname": "Nerdbank.Streams",
+    "version": "2.13.16",
+    "hash": "sha256-VdiB31IDleh/hDFtxAtL2N0WAHo8PgyyyX3Q6/un93A="
+  },
   {
     "pname": "Newtonsoft.Json",
     "version": "10.0.2",
@@ -884,6 +994,11 @@
     "version": "13.0.3",
     "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
   },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
+  },
   {
     "pname": "NGettext",
     "version": "0.6.7",
@@ -909,20 +1024,30 @@
     "version": "7.1.1",
     "hash": "sha256-KsKbbMB84kq2IkOI8PQdl0oIYmVlaN8U/+foHg//yZU="
   },
+  {
+    "pname": "PolyType",
+    "version": "1.3.1",
+    "hash": "sha256-J/7MGrY/O0MW429HtRFHPbOD21XLa0c1XSg+wJFky4w="
+  },
   {
     "pname": "Portable.BouncyCastle",
     "version": "1.9.0",
     "hash": "sha256-GOXM4TdTTodWlGzEfbMForTfTQI/ObJGnFZMSD6X8E4="
   },
+  {
+    "pname": "RumpSharp",
+    "version": "1.0.1",
+    "hash": "sha256-uV5k4tz02sX06pkjkNrE7Pl/puInvrCoMINoSqt4hMo="
+  },
   {
     "pname": "SharpAESCrypt",
-    "version": "2.0.3",
-    "hash": "sha256-2MDgbTbhUUvi87H53cNV4XcarflWC5T4kSSynuKOCNY="
+    "version": "3.0.0",
+    "hash": "sha256-oIRUnINkY0EckvyB1MSgEPbjyMqQCYTadfycSlsj/bk="
   },
   {
     "pname": "SharpCompress",
-    "version": "0.40.0",
-    "hash": "sha256-pxz5ef//xOUClwuyflO0eLAfUItFcwfq74Cf0Hj5c1E="
+    "version": "0.50.4",
+    "hash": "sha256-BFrEiG6q1U/LDpeFzaMSF45xQFefpL69PlI4RWzilws="
   },
   {
     "pname": "SharpZipLib",
@@ -936,28 +1061,28 @@
   },
   {
     "pname": "SkiaSharp",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-yUHsoau6WVQkzYV5UVnKcgpABiapa9aoTDd1pw/J5r8="
+    "version": "3.119.4",
+    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-jcf0FhUgOzxpJ4ENn1q5uPe8dT+kXl0/yUWJs+hDYNA="
+    "version": "3.119.4",
+    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
   },
   {
     "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-olbqFOHmkiCdlnXHU4l1lTb04yAPn21CvLNMP4AGncs="
+    "version": "3.119.4",
+    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
   },
   {
     "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-R+67ADA6luDa9b7xvsE4PSL6GWwQTaNYzw2WYou/ofQ="
+    "version": "3.119.4",
+    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
   },
   {
     "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "3.119.4-preview.1.1",
-    "hash": "sha256-Sd+KnMezIKbc4OLklHsfeM7EVZERtmawWuSCoaySteM="
+    "version": "3.119.4",
+    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
   },
   {
     "pname": "SMBLibrary",
@@ -969,6 +1094,11 @@
     "version": "1.5.4",
     "hash": "sha256-470p+EN55r9qF01+Hhlh9Fihdn06DLaGSSY8lfbxrM0="
   },
+  {
+    "pname": "SQLite",
+    "version": "3.53.4",
+    "hash": "sha256-VkHrWOiEKf1z0J/ClL2qYQpumQmfQUHekSpeSqbXc8o="
+  },
   {
     "pname": "sqlite-net-pcl",
     "version": "1.7.335",
@@ -981,33 +1111,53 @@
   },
   {
     "pname": "SQLitePCLRaw.bundle_e_sqlite3",
-    "version": "2.1.10",
-    "hash": "sha256-kZIWjH/TVTXRIsHPZSl7zoC4KAMBMWmgFYGLrQ15Occ="
+    "version": "2.1.11",
+    "hash": "sha256-kWRapMTVEfcc0DxnI9Ai1+RwAAcR2+HUu+WF+OeLJCs="
   },
   {
-    "pname": "SQLitePCLRaw.bundle_green",
-    "version": "2.1.10",
-    "hash": "sha256-IanG4p+Jb/2TYaxEEdKb/Ecs6TtJaboQYUCyC5sYC/s="
+    "pname": "SQLitePCLRaw.bundle_e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-4yXOYahryjgfvTVIcmRIHhxqOWY1Rv7IIDX6ZhGYwqE="
   },
   {
     "pname": "SQLitePCLRaw.bundle_green",
     "version": "2.1.2",
     "hash": "sha256-7858BCblsCoALR11Q7ejjPKHk7johTjWxgndHwUYNws="
   },
+  {
+    "pname": "SQLitePCLRaw.config.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-HDkIERpKFOiYg5g2vqnE2jkO3GabKXxATekkIqvuOrE="
+  },
+  {
+    "pname": "SQLitePCLRaw.core",
+    "version": "2.1.11",
+    "hash": "sha256-s/fxEoYlNf9c2C4HZueMzPCBvpiViDVlSpg7epB0GXY="
+  },
   {
     "pname": "SQLitePCLRaw.core",
-    "version": "2.1.10",
-    "hash": "sha256-gpZcYwiJVCVwCyJu0R6hYxyMB39VhJDmYh9LxcIVAA8="
+    "version": "3.0.5",
+    "hash": "sha256-dHa0uOBn2IxMtZijGJO1EQN7iOBcKNUk9LRDP+n2kEg="
   },
   {
     "pname": "SQLitePCLRaw.lib.e_sqlite3",
-    "version": "2.1.10",
-    "hash": "sha256-m2v2RQWol+1MNGZsx+G2N++T9BNtQGLLHXUjcwkdCnc="
+    "version": "2.1.2",
+    "hash": "sha256-34lJgnGvODwrjn9WTkkBIg2jzYph/ARi1QSiKedCyUo="
+  },
+  {
+    "pname": "SQLitePCLRaw.lib.e_sqlite3",
+    "version": "3.53.3",
+    "hash": "sha256-cstyR3khjgJIM6IeKQPHlanpDAv6AVIPJ5kMNkE/MtQ="
   },
   {
     "pname": "SQLitePCLRaw.provider.e_sqlite3",
-    "version": "2.1.10",
-    "hash": "sha256-MLs3jiETLZ7k/TgkHynZegCWuAbgHaDQKTPB0iNv7Fg="
+    "version": "2.1.2",
+    "hash": "sha256-e56+FgxEHqV3SGQx0ZAqzlscPxNUPXJ8Ls9rtqET1S4="
+  },
+  {
+    "pname": "SQLitePCLRaw.provider.e_sqlite3",
+    "version": "3.0.5",
+    "hash": "sha256-EMbT2qxDK7OC3aBsNeX3/8zjYYeSFBvZFlZSfwbvWyU="
   },
   {
     "pname": "SSH.NET",
@@ -1021,8 +1171,8 @@
   },
   {
     "pname": "SSH.NET",
-    "version": "2025.1.0",
-    "hash": "sha256-vtpvE5B+IxoMkq9CQMehoR5ZRtihaHQ4VyhmkkIjL98="
+    "version": "2026.0.0",
+    "hash": "sha256-slFd5haCEZj1z1Uw9eoZiRJzC741BO9Mau4ApmH+ysI="
   },
   {
     "pname": "SshNet.Agent",
@@ -1034,35 +1184,35 @@
     "version": "1.3.0",
     "hash": "sha256-kDpV7/n4plAPh+FqsPbCA/kFHHfmJGsJDTQg2wRLOfk="
   },
+  {
+    "pname": "StreamJsonRpc",
+    "version": "2.25.29",
+    "hash": "sha256-0Pe+axtiPfY4o1Nx6yl6oPffGP9QVV/JRIVz56XBERs="
+  },
   {
     "pname": "Swashbuckle.AspNetCore",
-    "version": "10.0.1",
-    "hash": "sha256-Z2PdGCqPnSW0JQOxxOYLAyiDQFfcMw1AUrUBVozb+Ww="
+    "version": "10.2.3",
+    "hash": "sha256-AztrzyU6LVUsEMaWegzdPksGisUh+wXsI02U1LOov9M="
   },
   {
     "pname": "Swashbuckle.AspNetCore.Swagger",
-    "version": "10.0.1",
-    "hash": "sha256-TcF+0JBZ2dhTeZv2H5uddxw9mEVmIzWOc21PoVjDUI4="
+    "version": "10.2.3",
+    "hash": "sha256-dTqnBh1DI/K3oSngYOMrXPmXDxMQPjCAMEQTOBcaKKs="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerGen",
-    "version": "10.0.1",
-    "hash": "sha256-J7G+I0OjaevX9J2SkuQagiL7ajbkx0ylfE2UWshxqZM="
+    "version": "10.2.3",
+    "hash": "sha256-6qF5z995SAqq0AkwSI4mK70Boww08amhW/YTOmUuLh8="
   },
   {
     "pname": "Swashbuckle.AspNetCore.SwaggerUI",
-    "version": "10.0.1",
-    "hash": "sha256-+VWj1VKSpMCt6TYuU4NJYebhp4DxQyVJnrqdgX6RJ/k="
+    "version": "10.2.3",
+    "hash": "sha256-7LJcUhAdEGhZ6CXIfjA1kDj+pZs3U6dgDTvX5KoXdIY="
   },
   {
     "pname": "System.ClientModel",
-    "version": "1.1.0",
-    "hash": "sha256-FiueWJawZGar++OztDFWxU2nQE5Vih9iYsc3uEx0thM="
-  },
-  {
-    "pname": "System.ClientModel",
-    "version": "1.7.0",
-    "hash": "sha256-R9tHPr+rDvwaS1RQUHVZHTnmAL9I79OvixuZ2Thp9rw="
+    "version": "1.11.0",
+    "hash": "sha256-wLbZlxAXOzKtjrdwrzvBdBTujt1QRwwGlbAa+Jx4PCc="
   },
   {
     "pname": "System.CodeDom",
@@ -1104,6 +1254,11 @@
     "version": "10.0.0",
     "hash": "sha256-ZFneSifHbDj3O+IbwHSSs5YpDEunTeu9Hnz9APZKOA8="
   },
+  {
+    "pname": "System.Drawing.Common",
+    "version": "4.7.0",
+    "hash": "sha256-D3qG+xAe78lZHvlco9gHK2TEAM370k09c6+SQi873Hk="
+  },
   {
     "pname": "System.Drawing.Common",
     "version": "7.0.0",
@@ -1111,13 +1266,13 @@
   },
   {
     "pname": "System.IdentityModel.Tokens.Jwt",
-    "version": "8.0.1",
-    "hash": "sha256-hW4f9zWs0afxPbcMqCA/FAGvBZbBFSkugIOurswomHg="
+    "version": "8.19.2",
+    "hash": "sha256-kEqfEiWkotfDUDphn0MsMqhOc82qQLXlbo5XYg58/io="
   },
   {
     "pname": "System.IdentityModel.Tokens.Jwt",
-    "version": "8.14.0",
-    "hash": "sha256-huaZiEg+jXsWnVA+kYmMbajYhagqi08mwZ0WhNml7ek="
+    "version": "8.22.0",
+    "hash": "sha256-f/ytqBQxSm3XxzYJTq4cLbmCBl9dffF8uonK7+k++vA="
   },
   {
     "pname": "System.IO.FileSystem.AccessControl",
@@ -1126,8 +1281,8 @@
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "6.0.0",
-    "hash": "sha256-gSxLJ/ujWthLknylguRv40mwMl/qNcqnFI9SNjQY6lE="
+    "version": "10.0.3",
+    "hash": "sha256-IK2hZpaQysKYAoM0AbEVgTwla5hhqaop7360Tb2tZzk="
   },
   {
     "pname": "System.IO.Hashing",
@@ -1151,23 +1306,23 @@
   },
   {
     "pname": "System.Memory.Data",
-    "version": "1.0.2",
-    "hash": "sha256-XiVrVQZQIz4NgjiK/wtH8iZhhOZ9MJ+X2hL2/8BrGN0="
+    "version": "10.0.3",
+    "hash": "sha256-HefKyCuNJ7bONOVqGi2WScG6XIoFyfGSwTQM9Ol06+U="
   },
   {
-    "pname": "System.Memory.Data",
+    "pname": "System.Reactive",
     "version": "6.0.0",
-    "hash": "sha256-83/bxn3vyv17dQDDqH1L3yDpluhOxIS5XR27f4OnCEo="
+    "hash": "sha256-hXB18OsiUHSCmRF3unAfdUEcbXVbG6/nZxcyz13oe9Y="
   },
   {
-    "pname": "System.Memory.Data",
-    "version": "8.0.1",
-    "hash": "sha256-cxYZL0Trr6RBplKmECv94ORuyjrOM6JB0D/EwmBSisg="
+    "pname": "System.Reactive",
+    "version": "6.1.0",
+    "hash": "sha256-zACYoZmKxHo0qKY8FOVa7jIsw7dN7WjdXdRRV95qY2Y="
   },
   {
     "pname": "System.Reactive",
-    "version": "6.0.0",
-    "hash": "sha256-hXB18OsiUHSCmRF3unAfdUEcbXVbG6/nZxcyz13oe9Y="
+    "version": "7.0.0",
+    "hash": "sha256-GB3SYMzwQzR4GhS4lq4pX1kaDqhWfREvaAdq8Q+nz5M="
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
@@ -1206,8 +1361,8 @@
   },
   {
     "pname": "Tmds.DBus.Protocol",
-    "version": "0.92.0",
-    "hash": "sha256-WZSB9eqSOIzsBfnpOJDIIopIhNxAH+UcZuD6W94PIN4="
+    "version": "0.94.1",
+    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
   },
   {
     "pname": "uplink.NET",
@@ -1296,12 +1451,12 @@
   },
   {
     "pname": "Websocket.Client",
-    "version": "5.2.0",
-    "hash": "sha256-5sVfK1iHclxunfm0ioSFFyo5tG8lPfchClBi4YgeJT4="
+    "version": "5.5.0",
+    "hash": "sha256-TY4ITkBMH+JEVwTUrZdFV5bCzCVLZGCgBlgunTaPIQM="
   },
   {
     "pname": "ZstdSharp.Port",
-    "version": "0.8.5",
-    "hash": "sha256-+UQFeU64md0LlSf9nMXif6hHnfYEKm+WRyYd0Vo2QvI="
+    "version": "0.8.8",
+    "hash": "sha256-9nlxkt7r9FNfBgHCJz51DaDAIGLjCj5KPEARuawiQDo="
   }
 ]
diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
index 04a6d33e7e31..aa4a3cc0e9bb 100644
--- a/pkgs/by-name/du/duplicati/package.nix
+++ b/pkgs/by-name/du/duplicati/package.nix
@@ -6,33 +6,47 @@
   fetchFromGitHub,
   autoPatchelfHook,
   dotnetCorePackages,
-  bun,
+  npm-lockfile-fix,
   icu,
   openssl,
   krb5,
 }:
 
 let
-  # for update.sh easy to handle
-  ngclientVersion = "0.0.226";
-  ngclientRev = "2cc3e2e088ddb4691bb389b0afa89287d399340e";
-  ngclientHash = "sha256-uMWOunSaV9HNhgH65P2boangZFe/9NCRb5BBqXv9TI0=";
+  version = "2.4.0.1";
+  channel = "stable";
+  buildDate = "2026-10-07";
+  ngclientVersion = "0.0.238";
+  ngclientRev = "374ce0d56d519caa88999989e10dc16ef39c4536";
+  ngclientHash = "sha256-4EGtVo79p7P+L21vnVhl1ameFe1RL+7nsEmickONrYw=";
 
   # from Duplicati/Server/webroot/ngclient/package.json
   ngclient = buildNpmPackage {
     pname = "ngclient";
     version = ngclientVersion;
+    __structuredAttrs = true;
+    strictDeps = true;
 
     src = fetchFromGitHub {
       owner = "duplicati";
       repo = "ngclient";
       rev = ngclientRev;
       hash = ngclientHash;
+
+      postFetch = ''
+        ${lib.getExe npm-lockfile-fix} -r $out/package-lock.json
+      '';
     };
 
-    npmDepsHash = "sha256-89l/1v8dncwImDgiQic2VN65K/dxIkEPCrsHCty2VV0=";
+    postPatch = ''
+      substituteInPlace package.json \
+        --replace-fail '"build:prod": "bun run gen:font & ng build' \
+                       '"build:prod": "npm run gen:font && ng build' \
+        --replace-fail '"gen:font": "ship-fg' \
+                       '"gen:font": "node node_modules/.bin/ship-fg'
+    '';
 
-    nativeBuildInputs = [ bun ];
+    npmDepsHash = "sha256-jDHpuGm7juGjlRQ4Sq85lW6lcSwYSczryYxdL8uE9gg=";
 
     npmBuildScript = "build:prod";
 
@@ -56,17 +70,16 @@ let
     '';
   };
 in
-buildDotnetModule rec {
+buildDotnetModule {
   pname = "duplicati";
-  version = "2.3.0.4";
-  channel = "stable";
-  buildDate = "2026-07-09";
+  inherit version channel buildDate;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "duplicati";
     repo = "duplicati";
     tag = "v${version}_${channel}_${buildDate}";
-    hash = "sha256-pVfcD7bIlZ/ZsMNwjPcg+DY6YFNm191ngEm5SrDukSw=";
+    hash = "sha256-f/NOjUiePDt1kDxEEH0NSKlgIKuZmoFax2+wgjN5Sdk=";
     stripRoot = true;
   };
 
@@ -85,11 +98,15 @@ buildDotnetModule rec {
     krb5
   ];
 
-  autoPatchelfIgnoreMissingDeps = lib.optionals (!stdenv.hostPlatform.isMusl) [
-    "libc.musl-x86_64.so.1"
-    "libc.musl-aarch64.so.1"
-    "libc.musl-armv7.so.1"
-  ];
+  autoPatchelfIgnoreMissingDeps =
+    lib.optionals (!stdenv.hostPlatform.isMusl) [
+      "libc.musl-x86_64.so.1"
+      "libc.musl-aarch64.so.1"
+      "libc.musl-armv7.so.1"
+    ]
+    ++ [
+      "liblog.so"
+    ];
 
   executables = [
     "Duplicati.Agent"
@@ -118,23 +135,29 @@ buildDotnetModule rec {
   '';
 
   postFixup = ''
-    mv $out/bin/Duplicati.Agent $out/bin/duplicati-agent
-    mv $out/bin/Duplicati.GUI.TrayIcon $out/bin/duplicati
-    mv $out/bin/Duplicati.Server $out/bin/duplicati-server
-    cp $out/bin/duplicati-server $out/lib/duplicati/duplicati-server
-    mv $out/bin/Duplicati.Service $out/bin/duplicati-service
-    mv $out/bin/Duplicati.CommandLine $out/bin/duplicati-cli
-    mv $out/bin/Duplicati.CommandLine.SyncTool $out/bin/duplicati-sync-tool
-    mv $out/bin/Duplicati.CommandLine.SourceTool $out/bin/duplicati-source-tool
-    mv $out/bin/Duplicati.CommandLine.DatabaseTool $out/bin/duplicati-database-tool
-    mv $out/bin/Duplicati.CommandLine.SharpAESCrypt $out/bin/duplicati-aescrypt
-    mv $out/bin/Duplicati.CommandLine.AutoUpdater $out/bin/duplicati-autoupdater
-    mv $out/bin/Duplicati.CommandLine.BackendTester $out/bin/duplicati-backend-tester
-    mv $out/bin/Duplicati.CommandLine.BackendTool $out/bin/duplicati-backend-tool
-    mv $out/bin/Duplicati.CommandLine.RecoveryTool $out/bin/duplicati-recovery-tool
-    mv $out/bin/Duplicati.CommandLine.SecretTool $out/bin/duplicati-secret-tool
-    mv $out/bin/Duplicati.CommandLine.ServerUtil $out/bin/duplicati-server-util
-    mv $out/bin/Duplicati.CommandLine.Snapshots $out/bin/duplicati-snapshots
+    for mapping in \
+      "Duplicati.Agent:duplicati-agent" \
+      "Duplicati.GUI.TrayIcon:duplicati" \
+      "Duplicati.Server:duplicati-server" \
+      "Duplicati.Service:duplicati-service" \
+      "Duplicati.CommandLine:duplicati-cli" \
+      "Duplicati.CommandLine.SyncTool:duplicati-sync-tool" \
+      "Duplicati.CommandLine.SourceTool:duplicati-source-tool" \
+      "Duplicati.CommandLine.DatabaseTool:duplicati-database-tool" \
+      "Duplicati.CommandLine.SharpAESCrypt:duplicati-aescrypt" \
+      "Duplicati.CommandLine.AutoUpdater:duplicati-autoupdater" \
+      "Duplicati.CommandLine.BackendTester:duplicati-backend-tester" \
+      "Duplicati.CommandLine.BackendTool:duplicati-backend-tool" \
+      "Duplicati.CommandLine.RecoveryTool:duplicati-recovery-tool" \
+      "Duplicati.CommandLine.SecretTool:duplicati-secret-tool" \
+      "Duplicati.CommandLine.ServerUtil:duplicati-server-util" \
+      "Duplicati.CommandLine.Snapshots:duplicati-snapshots"
+    do
+      IFS=: read -r source target <<< "$mapping"
+      mv "$out/bin/$source" "$out/bin/$target"
+    done
+
+    cp "$out/bin/duplicati-server" "$out/lib/duplicati/duplicati-server"
   '';
 
   passthru.updateScript = ./update.sh;
diff --git a/pkgs/by-name/du/duplicati/update.sh b/pkgs/by-name/du/duplicati/update.sh
index 8fb6dd0582cf..38101a66a008 100755
--- a/pkgs/by-name/du/duplicati/update.sh
+++ b/pkgs/by-name/du/duplicati/update.sh
@@ -1,63 +1,56 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-prefetch-github prefetch-npm-deps
+#!nix-shell -i bash -p curl jq nix-prefetch-github prefetch-npm-deps npm-lockfile-fix
 
 set -euo pipefail
 
-OWNER="duplicati"
-REPO="duplicati"
-
+OWNER=duplicati
+REPO=duplicati
+NGCLIENT_REPO=ngclient
 SCRIPT_DIR=$(dirname "$(readlink -f "$0")")
 TARGET="$SCRIPT_DIR/package.nix"
-
 TMP=$(mktemp -d)
 trap 'rm -rf "$TMP"' EXIT
 
-TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/$OWNER/$REPO/tags" |
+github_api() {
+  if [[ -n ${GITHUB_TOKEN:-} ]]; then
+    curl -fsSL -u ":$GITHUB_TOKEN" "$1"
+  else
+    curl -fsSL "$1"
+  fi
+}
+
+github_hash() {
+  nix-prefetch-github "$1" "$2" --rev "$3" | jq -er '.hash'
+}
+
+TAG=$(github_api "https://api.github.com/repos/$OWNER/$REPO/tags" |
   jq -r '.[].name' |
   grep -E '^v[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+_stable_' |
   sort -Vr |
-  head -n1)
-
-VERSION=$(echo "$TAG" | cut -d_ -f1 | sed 's/^v//')
-CHANNEL=$(echo "$TAG" | cut -d_ -f2)
-DATE=$(echo "$TAG" | cut -d_ -f3)
-
-HASH=$(nix-prefetch-github $OWNER $REPO --rev "$TAG" |
-  jq -r '.hash')
-
-curl -sL \
-  -o "$TMP/package.json" \
-  "https://raw.githubusercontent.com/$OWNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json"
-
-NGCLIENT_VERSION=$(
-  jq -r '.dependencies["@duplicati/ngclient"]' \
-    "$TMP/package.json" |
-    sed 's/^[^0-9]*//'
-)
-
-NGCLIENT_REV=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
-  -s "https://api.github.com/search/commits?q=repo:duplicati/ngclient+$NGCLIENT_VERSION" |
-  jq -r '.items[0].sha')
-
-NGCLIENT_HASH=$(
-  nix-prefetch-github $OWNER ngclient --rev "$NGCLIENT_REV" |
-    jq -r .hash
-)
-
-curl -sL \
-  -o "$TMP/package-lock.json" \
-  "https://raw.githubusercontent.com/$OWNER/ngclient/$NGCLIENT_REV/package-lock.json"
-
-NGCLIENT_NPM_DEPS_HASH="$(prefetch-npm-deps "$TMP"/package-lock.json)"
-
-echo "version=$VERSION"
-echo "channel=$CHANNEL"
-echo "date=$DATE"
-
-echo "ngclientVersion=$NGCLIENT_VERSION"
-echo "ngclientRev=$NGCLIENT_REV"
-echo "ngclientHash=$NGCLIENT_HASH"
-echo "npmDepsHash=$NGCLIENT_NPM_DEPS_HASH"
+  sed -n '1p')
+IFS=_ read -r VERSION CHANNEL DATE <<< "${TAG#v}"
+HASH=$(github_hash "$OWNER" "$REPO" "$TAG")
+
+NGCLIENT_VERSION=$(curl -fsSL \
+  "https://raw.githubusercontent.com/$OWNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json" |
+  jq -er '.dependencies["@duplicati/ngclient"]' |
+  sed 's/^[^0-9]*//')
+NGCLIENT_REV=$(github_api "https://api.github.com/search/commits?q=repo:$OWNER/$NGCLIENT_REPO+$NGCLIENT_VERSION" |
+  jq -er '.items[0].sha')
+
+NGCLIENT_SRC="$TMP/$NGCLIENT_REPO"
+mkdir -p "$NGCLIENT_SRC"
+curl -fsSL "https://github.com/$OWNER/$NGCLIENT_REPO/archive/$NGCLIENT_REV.tar.gz" |
+  tar -xz -C "$NGCLIENT_SRC" --strip-components=1
+
+npm-lockfile-fix -r "$NGCLIENT_SRC/package-lock.json"
+NGCLIENT_HASH=$(nix hash path --sri "$NGCLIENT_SRC")
+NGCLIENT_NPM_DEPS_HASH=$(prefetch-npm-deps "$NGCLIENT_SRC/package-lock.json")
+
+printf 'Duplicati %s (%s, %s)\nngclient %s (%s)\n' \
+  "$VERSION" "$CHANNEL" "$DATE" "$NGCLIENT_VERSION" "$NGCLIENT_REV"
+printf 'Source hash: %s\nngclient hash: %s\nnpmDepsHash: %s\n' \
+  "$HASH" "$NGCLIENT_HASH" "$NGCLIENT_NPM_DEPS_HASH"
 
 sed -i \
   -e "/ngclientVersion = /c\  ngclientVersion = \"$NGCLIENT_VERSION\";" \
