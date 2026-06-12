From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] naps2: add darwin support, inline patches, update deps
Date: Fri, 12 Jun 2026 21:04:46 +0000
Message-ID: <531150.patch.fcef2b46e21d@nixpkgs.nixlore.dev>
In-Reply-To: <531150@nixpkgs.nixlore.dev>
References: <531150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531150/commits/fcef2b46e21deea1cb45a8e6bb5c3ba2eb1ce0dc
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naps2/01-donate-button.patch |  14 -
 pkgs/by-name/na/naps2/02-button-dpi.patch    |  14 -
 pkgs/by-name/na/naps2/deps.json              | 340 +++++++++++++------
 pkgs/by-name/na/naps2/package.nix            | 324 +++++++++++++++---
 4 files changed, 529 insertions(+), 163 deletions(-)
 delete mode 100644 pkgs/by-name/na/naps2/01-donate-button.patch
 delete mode 100644 pkgs/by-name/na/naps2/02-button-dpi.patch

diff --git a/pkgs/by-name/na/naps2/01-donate-button.patch b/pkgs/by-name/na/naps2/01-donate-button.patch
deleted file mode 100644
index e9ddbbedc9d2..000000000000
--- a/pkgs/by-name/na/naps2/01-donate-button.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/NAPS2.Lib/EtoForms/Ui/AboutForm.cs b/NAPS2.Lib/EtoForms/Ui/AboutForm.cs
---- a/NAPS2.Lib/EtoForms/Ui/AboutForm.cs
-+++ b/NAPS2.Lib/EtoForms/Ui/AboutForm.cs
-@@ -26,8 +26,8 @@ public class AboutForm : EtoDialogBase
-         _donateButton = C.Button(UiStrings.Donate, () => ProcessHelper.OpenUrl(DONATE_URL));
-         _donateButton.BackgroundColor = Color.FromRgb(0xfeda96);
-         _donateButton.TextColor = Color.FromRgb(0x1b464e);
--        _donateButton.Font = new Font(_donateButton.Font.Family, _donateButton.Font.Size * 11 / 10,
--            FontStyle.Italic | FontStyle.Bold);
-+        try { _donateButton.Font = new Font(_donateButton.Font.Family, _donateButton.Font.Size * 11 / 10,
-+            FontStyle.Italic | FontStyle.Bold); } catch {};
-         EtoPlatform.Current.ConfigureDonateButton(_donateButton);
- 
-         _enableDebugLogging.Checked = config.Get(c => c.EnableDebugLogging);
diff --git a/pkgs/by-name/na/naps2/02-button-dpi.patch b/pkgs/by-name/na/naps2/02-button-dpi.patch
deleted file mode 100644
index d5579697a62c..000000000000
--- a/pkgs/by-name/na/naps2/02-button-dpi.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/NAPS2.Lib/EtoForms/Layout/C.cs b/NAPS2.Lib/EtoForms/Layout/C.cs
---- a/NAPS2.Lib/EtoForms/Layout/C.cs
-+++ b/NAPS2.Lib/EtoForms/Layout/C.cs
-@@ -121,8 +121,8 @@ public static class C
-         if (flags.HasFlag(ButtonFlags.LargeText))
-         {
-             var baseFontSize = button.Font.Size;
--            EtoPlatform.Current.AttachDpiDependency(button,
--                _ => button.Font = new Font(button.Font.Family, baseFontSize * 4 / 3));
-+            EtoPlatform.Current.AttachDpiDependency(button, _ => {
-+                try { button.Font = new Font(button.Font.Family, baseFontSize * 4 / 3); } catch {}});
-         }
-         EtoPlatform.Current.ConfigureImageButton(button, flags);
-         return button;
diff --git a/pkgs/by-name/na/naps2/deps.json b/pkgs/by-name/na/naps2/deps.json
index 143e54bc60d6..33c8bb4eb6a4 100644
--- a/pkgs/by-name/na/naps2/deps.json
+++ b/pkgs/by-name/na/naps2/deps.json
@@ -1,9 +1,4 @@
 [
-  {
-    "pname": "AtkSharp",
-    "version": "3.24.24.95",
-    "hash": "sha256-NgdWbXToBHhEVbvPrFcwXeit5iaqbBmNPQiC0jPKlnQ="
-  },
   {
     "pname": "Autofac",
     "version": "8.0.0",
@@ -14,11 +9,6 @@
     "version": "0.4.1",
     "hash": "sha256-Lkw67ask0hFtv+JoST304S8SzpM3U7nfhXLyyzfM9Os="
   },
-  {
-    "pname": "CairoSharp",
-    "version": "3.24.24.95",
-    "hash": "sha256-ycdgmQyQ1uSshI/9uMaqn5OBxRF8RADf4Tn/TptE2BU="
-  },
   {
     "pname": "CommandLineParser",
     "version": "2.9.1",
@@ -35,24 +25,14 @@
     "hash": "sha256-bxWYDbgfhc/tFwUVAt1K9bGiixo8o58plQxRnaJzYgM="
   },
   {
-    "pname": "Eto.Platform.Gtk",
+    "pname": "Eto.Platform.Mac64",
     "version": "2.8.3",
-    "hash": "sha256-U78xU1QwGpCEJTmAYZS5AQJU7d2SqISqZcZ10z0UYis="
+    "hash": "sha256-O5Sd90lHE7SIS2hON5AwA9w/bATnJqiXOhqfrwpGzS0="
   },
   {
-    "pname": "GdkSharp",
-    "version": "3.24.24.95",
-    "hash": "sha256-NYjADgZG9TUQDIZiSSXDAxj5PyX/B7oKRo9f8Oyb4vI="
-  },
-  {
-    "pname": "GioSharp",
-    "version": "3.24.24.95",
-    "hash": "sha256-5THx4af5PghPnQxXdnsC+wtVcoslh+0636WkB1FaPYg="
-  },
-  {
-    "pname": "GLibSharp",
-    "version": "3.24.24.95",
-    "hash": "sha256-1pDRkKoUI9fLJBcTA2DBlpVccJl2GyAdL+VKjsFbttA="
+    "pname": "Eto.Platform.macOS",
+    "version": "2.8.3",
+    "hash": "sha256-vzMMo1Fk55M0TJ20+M2UlLXdZ4v6UTb7KcI4Mtpmtw4="
   },
   {
     "pname": "Google.Protobuf",
@@ -74,11 +54,6 @@
     "version": "3.0.0",
     "hash": "sha256-Zy9ry4iZQ1QgwJ/StPgOdE1nCq0EXBe3k402ET7Tzeo="
   },
-  {
-    "pname": "GtkSharp",
-    "version": "3.24.24.95",
-    "hash": "sha256-sBvk5Ecf2i6c2fYVjMBVoXz0I6IlucOWeE2czZH9QHg="
-  },
   {
     "pname": "IsExternalInit",
     "version": "1.0.3",
@@ -89,6 +64,56 @@
     "version": "2.0.1",
     "hash": "sha256-zeIKCov4J6rKfbgsre0hEDVoFyHVGsrRAf/izZqTytA="
   },
+  {
+    "pname": "Microsoft.AspNetCore.App.Ref",
+    "version": "6.0.36",
+    "hash": "sha256-9jDkWbjw/nd8yqdzVTagCuqr6owJ/DUMi4BlUZT4hWU="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Ref",
+    "version": "8.0.26",
+    "hash": "sha256-MUs1bS2Jgf0aYp301ifqJzojxBSXvDj3MKrY6SOg//s="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",
+    "version": "6.0.36",
+    "hash": "sha256-JQULJyF0ivLoUU1JaFfK/HHg+/qzpN7V2RR2Cc+WlQ4="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",
+    "version": "8.0.26",
+    "hash": "sha256-AnlUeIhHXDF2gRR+Pm4FAAg0FaQ0P4ijcnV9uNkvU3I="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
+    "version": "6.0.36",
+    "hash": "sha256-zUsVIpV481vMLAXaLEEUpEMA9/f1HGOnvaQnaWdzlyY="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
+    "version": "8.0.26",
+    "hash": "sha256-uz5qfdCby6iiFJNpUb6970n/c4GLB3RQZWaBqRd4+SY="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.osx-arm64",
+    "version": "6.0.36",
+    "hash": "sha256-2seqZcz0JeUjkzh3QcGa9TcJ4LUafpFjTRk+Nm8T6T0="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.osx-arm64",
+    "version": "8.0.26",
+    "hash": "sha256-BffGudiVcWpiVoZb6GSM6/tK79Qa+SeEk/qI5P8kd1I="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.osx-x64",
+    "version": "6.0.36",
+    "hash": "sha256-yxLafxiBKkvfkDggPk0P9YZIHBkDJOsFTO7/V9mEHuU="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.osx-x64",
+    "version": "8.0.26",
+    "hash": "sha256-nXHa4aRIze07FN8ppsIGak8WaUFNCM6IVqrt7XJxOmo="
+  },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
     "version": "8.0.0",
@@ -140,24 +165,124 @@
     "hash": "sha256-FU8qj3DR8bDdc1c+WeGZx/PCZeqqndweZM9epcpXjSo="
   },
   {
-    "pname": "Microsoft.NETCore.App",
-    "version": "2.1.30",
-    "hash": "sha256-DucpZ4+YQ0g7GMOcEjsNJj2Ol1jynqEyUZwpzY7keYE="
+    "pname": "Microsoft.macOS.Ref.net9.0_15.0",
+    "version": "15.0.9617",
+    "hash": "sha256-HgagSY49HRz9lm/aRuc/WULL9Py3QwgeCvgcyoX+Ogk="
+  },
+  {
+    "pname": "Microsoft.macOS.Runtime.osx-arm64.net9.0_15.0",
+    "version": "15.0.9617",
+    "hash": "sha256-LNqbEzs2jiopLX+s62xV2ONbP6uh5CiHNhQp+ZrvcTA="
   },
   {
-    "pname": "Microsoft.NETCore.DotNetAppHost",
-    "version": "2.1.30",
-    "hash": "sha256-S32dRd5Qw5P/Srjaz849B0P8hcG02ZzmJcDY0GLdS2U="
+    "pname": "Microsoft.macOS.Runtime.osx-x64.net9.0_15.0",
+    "version": "15.0.9617",
+    "hash": "sha256-Pf04+xHLkxS9+mOxzTKaSzQjAvWxi3t8inmHv9XIScQ="
   },
   {
-    "pname": "Microsoft.NETCore.DotNetHostPolicy",
-    "version": "2.1.30",
-    "hash": "sha256-/G5C9pmkaM1ReoMTD7QNUsm+oHkjZrK9qHdrTZVUZv4="
+    "pname": "Microsoft.macOS.Sdk.net9.0_15.0",
+    "version": "15.0.9617",
+    "hash": "sha256-cPyKUTfOgSxrME/HK8cFBHi/Ld4csx++DfXjGEqhT3M="
   },
   {
-    "pname": "Microsoft.NETCore.DotNetHostResolver",
-    "version": "2.1.30",
-    "hash": "sha256-5gx6yqwbWsWWKOmldsLnN5o8fXQf2rbSUknSEhs1c0w="
+    "pname": "Microsoft.NET.Runtime.MonoAOTCompiler.Task",
+    "version": "9.0.15",
+    "hash": "sha256-P3KESMrZVXK20J+8RBZesqvFABfbUtGNFGZeqQIVsr8="
+  },
+  {
+    "pname": "Microsoft.NET.Runtime.MonoTargets.Sdk",
+    "version": "9.0.15",
+    "hash": "sha256-6FWw/pc9Y98ncIABtRC304Hv60SSt97p8yJT7TC6YQ8="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.linux-arm64",
+    "version": "6.0.36",
+    "hash": "sha256-9lC/LYnthYhjkWWz2kkFCvlA5LJOv11jdt59SDnpdy0="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.linux-arm64",
+    "version": "8.0.26",
+    "hash": "sha256-B/ZBybvQffaZbm4Qfj5eZeJhY0MjNJHurHEHoKppO/I="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.linux-x64",
+    "version": "6.0.36",
+    "hash": "sha256-VFRDzx7LJuvI5yzKdGmw/31NYVbwHWPKQvueQt5xc10="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.linux-x64",
+    "version": "8.0.26",
+    "hash": "sha256-coYzFxON1pY8TL0wTpjQJe5P9EdRKYwoY2L3rWPbq3Y="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.osx-arm64",
+    "version": "6.0.36",
+    "hash": "sha256-DaSWwYACJGolEBuMhzDVCj/rQTdDt061xCVi+gyQnuo="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.osx-arm64",
+    "version": "8.0.26",
+    "hash": "sha256-MtstdGwr75/wcxaLoSmy22Cen5/LVWv0tavkknSUoN0="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.osx-x64",
+    "version": "6.0.36",
+    "hash": "sha256-FrRny9EI6HKCKQbu6mcLj5w4ooSRrODD4Vj2ZMGnMd4="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Host.osx-x64",
+    "version": "8.0.26",
+    "hash": "sha256-0D+ZGwDXWbqNSFXEzL/b+h4wqXHnIAjDeXq8+ylpK7g="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Ref",
+    "version": "6.0.36",
+    "hash": "sha256-9LZgVoIFF8qNyUu8kdJrYGLutMF/cL2K82HN2ywwlx8="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Ref",
+    "version": "8.0.26",
+    "hash": "sha256-wFpMFLpL8jV5lEvJ7NPKtE2CqtVmO6tKdj2d1v+7Ns0="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
+    "version": "6.0.36",
+    "hash": "sha256-k3rxvUhCEU0pVH8KgEMtkPiSOibn+nBh+0zT2xIfId8="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-arm64",
+    "version": "8.0.26",
+    "hash": "sha256-7T/EYKHwpd/dZJ2aQ9Vm/8FB/yPO14rVSLXRstAeC/0="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
+    "version": "6.0.36",
+    "hash": "sha256-U8wJ2snSDFqeAgDVLXjnniidC7Cr5aJ1/h/BMSlyu0c="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
+    "version": "8.0.26",
+    "hash": "sha256-wO/R0iVH5VIPmtwWF175y6WwNRfoYYwTyUZJOfc7Rlc="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.osx-arm64",
+    "version": "6.0.36",
+    "hash": "sha256-UfLcrL2Gj/OLz0s92Oo+OCJeDpZFAcQLPLiSNND8D5Y="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.osx-arm64",
+    "version": "8.0.26",
+    "hash": "sha256-4q4X6165uXLwjARJ6Igono5q6t28r99YcNZcbL600gc="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.osx-x64",
+    "version": "6.0.36",
+    "hash": "sha256-0xIJYFzxdMcnCj3wzkFRQZSnQcPHzPHMzePRIOA3oJs="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.osx-x64",
+    "version": "8.0.26",
+    "hash": "sha256-53o+JETHwf/mYl0RuBoqaKYlGERdufDb6jej7E3Pt6Y="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -169,11 +294,6 @@
     "version": "1.1.1",
     "hash": "sha256-8hLiUKvy/YirCWlFwzdejD2Db3DaXhHxT7GSZx/znJg="
   },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "2.1.14",
-    "hash": "sha256-eDbkdKujlhWqhcbembwpyM4DKrROdhJVB74YP/VjdVU="
-  },
   {
     "pname": "Microsoft.NETCore.Targets",
     "version": "1.1.0",
@@ -185,9 +305,14 @@
     "hash": "sha256-WLsf1NuUfRWyr7C7Rl9jiua9jximnVvzy6nk2D2bVRc="
   },
   {
-    "pname": "Microsoft.NETCore.Targets",
-    "version": "2.0.0",
-    "hash": "sha256-Qk2PbbhZpPzb88JiQQcXlNK6RDBfP1of6g337RTMWVs="
+    "pname": "Microsoft.NETFramework.ReferenceAssemblies",
+    "version": "1.0.3",
+    "hash": "sha256-FBoJP5DHZF0QHM0xLm9yd4HJZVQOuSpSKA+VQRpphEE="
+  },
+  {
+    "pname": "Microsoft.NETFramework.ReferenceAssemblies.net462",
+    "version": "1.0.3",
+    "hash": "sha256-7mkqhFdDUAkQhV1MMwym6e+HwW4W90DkR00YcYXWbiE="
   },
   {
     "pname": "Microsoft.Win32.Primitives",
@@ -219,6 +344,11 @@
     "version": "1.0.1",
     "hash": "sha256-HHBDTkCduzPNjwanQBvjjPP/A+kSFh0cyKVhCiXkoXQ="
   },
+  {
+    "pname": "NAPS2.Sane.Binaries",
+    "version": "1.1.0",
+    "hash": "sha256-LKTIhiFlUlFRJWjMNtomBfTEbvHF3BvMagg0QBGZrH0="
+  },
   {
     "pname": "NAPS2.Tesseract.Binaries",
     "version": "1.4.0",
@@ -249,11 +379,6 @@
     "version": "5.3.11",
     "hash": "sha256-DP3R51h+9kk06N63U+1C4/JCZTFiADeYTROToAA2R0g="
   },
-  {
-    "pname": "PangoSharp",
-    "version": "3.24.24.95",
-    "hash": "sha256-YhltIz1jisJqR2ZxvbYy0ybi4oGw6qR2SkjF/2aWiBQ="
-  },
   {
     "pname": "Polyfill",
     "version": "4.9.0",
@@ -344,46 +469,6 @@
     "version": "4.3.2",
     "hash": "sha256-g9Uiikrl+M40hYe0JMlGHe/lrR0+nN05YF64wzLmBBA="
   },
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.App",
-    "version": "2.1.30",
-    "hash": "sha256-0kRKwOZr5ZAoYRlSSntAZkvbG9jjIosteg79KggjOQ0="
-  },
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.DotNetAppHost",
-    "version": "2.1.30",
-    "hash": "sha256-gdd3w8hQ4gg+wHx0p5dc9LS+Vw1GhNa0JKfsLQ8a9QI="
-  },
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.DotNetHostPolicy",
-    "version": "2.1.30",
-    "hash": "sha256-3FHYUUXakKScAxdfO9U4SQPAdslGewAeRaSntzvRUr4="
-  },
-  {
-    "pname": "runtime.linux-arm64.Microsoft.NETCore.DotNetHostResolver",
-    "version": "2.1.30",
-    "hash": "sha256-a8bVHitAuYoDFlBZQ5oaQR9xTTiubQTko/TplHni30s="
-  },
-  {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.App",
-    "version": "2.1.30",
-    "hash": "sha256-C68Sv04pdUcOcZunGCv9BD6sC+80U3Iv3FsZyZ+ayfM="
-  },
-  {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.DotNetAppHost",
-    "version": "2.1.30",
-    "hash": "sha256-/VWZBxBvHI8n5so2GU6Eo3Jzj4lVk+ouIH0sbyrcNFc="
-  },
-  {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.DotNetHostPolicy",
-    "version": "2.1.30",
-    "hash": "sha256-gaUvRbpiC8ApcwC4FA0F4G8fmvp4xDL6FrnpizmKaf8="
-  },
-  {
-    "pname": "runtime.linux-x64.Microsoft.NETCore.DotNetHostResolver",
-    "version": "2.1.30",
-    "hash": "sha256-Je0Ov7Mhqe6zH7+WTkbRkIbXbp/NefQ30xeYd6Ho3+g="
-  },
   {
     "pname": "runtime.native.System",
     "version": "4.3.0",
@@ -514,6 +599,11 @@
     "version": "4.3.0",
     "hash": "sha256-XqZWb4Kd04960h4U9seivjKseGA/YEIpdplfHYHQ9jk="
   },
+  {
+    "pname": "System.Buffers",
+    "version": "4.5.1",
+    "hash": "sha256-wws90sfi9M7kuCPWkv1CEYMJtCqx9QB/kj0ymlsNaxI="
+  },
   {
     "pname": "System.Collections",
     "version": "4.3.0",
@@ -584,6 +674,21 @@
     "version": "4.3.0",
     "hash": "sha256-R5uiSL3l6a3XrXSSL6jz+q/PcyVQzEAByiuXZNSqD/A="
   },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.1",
+    "hash": "sha256-7JhQNSvE6JigM1qmmhzOX3NiZ6ek82R4whQNb+FpBzg="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.3",
+    "hash": "sha256-Cvl7RbRbRu9qKzeRBWjavUkseT2jhZBUWV1SPipUWFk="
+  },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.4",
+    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
+  },
   {
     "pname": "System.Memory",
     "version": "4.5.5",
@@ -599,6 +704,16 @@
     "version": "4.3.0",
     "hash": "sha256-MY7Z6vOtFMbEKaLW9nOSZeAjcWpwCtdO7/W1mkGZBzE="
   },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.4.0",
+    "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
+  },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.5.0",
+    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8="
+  },
   {
     "pname": "System.Private.Uri",
     "version": "4.3.0",
@@ -639,6 +754,26 @@
     "version": "4.3.0",
     "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
   },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.5.2",
+    "hash": "sha256-8eUXXGWO2LL7uATMZye2iCpQOETn2jCcjUhG6coR5O8="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.5.3",
+    "hash": "sha256-lnZMUqRO4RYRUeSO8HSJ9yBHqFHLVbmenwHWkIU20ak="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "4.7.0",
+    "hash": "sha256-pORThFo85P8TrmfZCCPIXysVPcV2nW8hRlO6z4jVJps="
+  },
+  {
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.0.0",
+    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
+  },
   {
     "pname": "System.Runtime.Extensions",
     "version": "4.3.0",
@@ -654,6 +789,11 @@
     "version": "4.3.0",
     "hash": "sha256-8sDH+WUJfCR+7e4nfpftj/+lstEiZixWUBueR2zmHgI="
   },
+  {
+    "pname": "System.Runtime.InteropServices.NFloat.Internal",
+    "version": "6.0.1",
+    "hash": "sha256-js6lmRBDsO0mUWQ7g8IwoWi3aww0LAXAB9iI7hwLKgc="
+  },
   {
     "pname": "System.Runtime.Numerics",
     "version": "4.3.0",
@@ -724,6 +864,16 @@
     "version": "8.0.1",
     "hash": "sha256-hgCfF91BDd/eOtLEd5jhjzgJdvwmVv4/b42fXRr3nvo="
   },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.5.2",
+    "hash": "sha256-EqJF9TppMHTKvpR6emrdA61zalMW3HwrZ7j6Bn4bBuo="
+  },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.5.4",
+    "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="
+  },
   {
     "pname": "System.ValueTuple",
     "version": "4.5.0",
diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 03a6338a37fd..f91134ce89f5 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -4,81 +4,325 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
+  runCommand,
+  symlinkJoin,
+  writeText,
   wrapGAppsHook3,
+  makeBinaryWrapper,
   gtk3,
   gdk-pixbuf,
   glib,
+  at-spi2-core,
+  cairo,
+  pango,
   sane-backends,
   libnotify,
   libtiff,
+  apple-sdk_15,
+  cctools,
+  darwin,
+  zlib,
+  libiconv,
 }:
 
-buildDotnetModule rec {
+let
+  inherit (stdenv.hostPlatform) isDarwin;
+  sdk = dotnetCorePackages.sdk_9_0;
+
+  gtkLibs = [
+    gtk3
+    gdk-pixbuf
+    glib
+    at-spi2-core
+    cairo
+    pango
+  ];
+in
+
+buildDotnetModule (finalAttrs: {
   pname = "naps2";
   version = "8.2.1";
 
   src = fetchFromGitHub {
     owner = "cyanfish";
     repo = "naps2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1OPFWmy9eDRnMJjYdzYubgfde7MNix8ZsSuN2ZHsvco=";
   };
 
-  patches = [
-    ./01-donate-button.patch
-    ./02-button-dpi.patch
-  ];
+  passthru = {
+    # The unwrapped SDK overlaid with the macos workload, equivalent to what
+    # `dotnet workload install macos` produces in a writable SDK installation.
+    sdkWithMacosWorkload =
+      let
+        # Fetch-deps does not know about workloads, so re-add
+        # these entries when regenerating deps.json.
+        workloadPackEntries = builtins.filter (
+          pack:
+          lib.hasPrefix "Microsoft.macOS." pack.pname || lib.hasPrefix "Microsoft.NET.Runtime." pack.pname
+        ) (lib.importJSON ./deps.json);
 
-  projectFile = "NAPS2.App.Gtk/NAPS2.App.Gtk.csproj";
-  nugetDeps = ./deps.json;
+        # Workload install records live under the SDK feature band (9.0.313 -> 9.0.300).
+        featureBand =
+          lib.versions.majorMinor sdk.version
+          + "."
+          + builtins.substring 0 1 (lib.versions.patch sdk.version)
+          + "00";
 
-  dotnetFlags = [
-    "-p:TargetFrameworks=net9"
-  ];
+        installState = writeText "InstallState.json" (
+          builtins.toJSON {
+            version =
+              (lib.findFirst (pack: lib.hasPrefix "Microsoft.macOS.Sdk" pack.pname) null workloadPackEntries)
+              .version;
+            isInstalled = true;
+          }
+        );
 
-  executables = [ "naps2" ];
+        # Create a tree of just the workload packs. symlinkJoin will merge this
+        # cleanly with the 'packs' directory from sdk.unwrapped.
+        workloadPacksTree = runCommand "dotnet-macos-workload-packs-tree" { } ''
+          ${lib.concatMapStrings (entry: ''
+            mkdir -p $out/packs/${entry.pname}
+            ln -s \
+              ${dotnetCorePackages.fetchNupkg entry}/share/nuget/packages/${lib.toLower entry.pname}/${entry.version} \
+              $out/packs/${entry.pname}/${entry.version}
+          '') workloadPackEntries}
+        '';
 
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
-  dotnet-runtime = dotnetCorePackages.runtime_9_0;
+      in
+      symlinkJoin {
+        name = "dotnet-sdk-macos-workload";
+
+        paths = [
+          sdk.unwrapped
+          workloadPacksTree
+        ];
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
+        postBuild = ''
+          install -Dm644 ${installState} $out/metadata/workloads/${featureBand}/microsoft.net.sdk.macos/InstallState.json
+        '';
+      };
 
+    # A fake Xcode.app that fools the Xamarin macOS toolchain, grafted in
+    # as a skeleton that doubles-back to apple-sdk
+    xcode =
+      let
+        toolchainBin = symlinkJoin {
+          name = "xcode-stub-toolchain";
+          # apple-sdk's toolchain ships no compiler or linker; fix that
+          paths = [
+            "${apple-sdk_15}/Toolchains/XcodeDefault.xctoolchain/usr"
+            stdenv.cc
+            cctools
+            darwin.sigtool
+          ];
+        };
+        # MacOSX.platform Info.plist must cater to two audiences at once: the keys
+        # that`xcrun` parses to register and the AdditionalInfo DT* that Xamarin's CompileAppManifest
+        # needs
+        platformPlist = plist {
+          CFBundleIdentifier = "com.apple.platform.macosx";
+          Identifier = "com.apple.platform.macosx";
+          Name = "macosx";
+          Description = "macOS";
+          FamilyName = "macOS";
+          FamilyIdentifier = "macosx";
+          Type = "Platform";
+          Version = "15.5";
+          MinimumSDKVersion = "14.0";
+          AdditionalInfo = {
+            DTPlatformName = "macosx";
+            DTPlatformVersion = "15.5";
+            DTPlatformBuild = "16F6";
+          };
+        };
+        plist = attrs: writeText "stub.plist" (lib.generators.toPlist { escape = true; } attrs);
+        xcodePlist = {
+          CFBundleShortVersionString = "16.4";
+          CFBundleVersion = "23792";
+        };
+      in
+      runCommand "xcode-stub-16.4" { } ''
+        shopt -s nullglob
+
+        dev="$out/Contents/Developer"
+        toolchain="$dev/Toolchains/XcodeDefault.xctoolchain"
+        platform="$dev/Platforms/MacOSX.platform"
+        platformSource="${apple-sdk_15}/Platforms/MacOSX.platform"
+
+        mkdir --parents \
+          "$out/Contents/MacOS" \
+          "$toolchain/usr" \
+          "$platform/Developer/SDKs"
+
+        touch "$out/Contents/MacOS/Xcode"
+        cp ${
+          plist (xcodePlist // { CFBundleIdentifier = "com.apple.dt.Xcode"; })
+        } "$out/Contents/Info.plist"
+        cp ${plist (xcodePlist // { ProductBuildVersion = "16F6"; })} "$out/Contents/version.plist"
+        cp ${platformPlist} "$platform/Info.plist"
+
+        # Link Static Toolchain and Apple SDK Assets for availability
+        ln --symbolic "${apple-sdk_15}/Library" "$dev/Library"
+        ln --symbolic "${apple-sdk_15}/usr" "$dev/usr"
+        ln --symbolic "${apple-sdk_15}/Toolchains/XcodeDefault.xctoolchain/ToolchainInfo.plist" "$toolchain/ToolchainInfo.plist"
+        ln --symbolic "${toolchainBin}/bin" "$toolchain/usr/bin"
+
+        source="$platformSource/Developer"
+        destination="$platform/Developer"
+
+        # Symlink everything in Developer/ EXCEPT... the SDKs directory
+        for entry in "$source"/*; do
+          name="''${entry##*/}"
+          [[ "$name" == "SDKs" ]] || ln --symbolic "$entry" "$destination/$name"
+        done
+
+        # Rebuild only the SDKs tree with specific symlink/copy logic
+        for sdk in "$source/SDKs"/*; do
+          name="''${sdk##*/}"
+          target="$destination/SDKs/$name"
+
+          if [[ -L "$sdk" ]]; then
+            cp --no-dereference "$sdk" "$target"
+          else
+            mkdir --parents "$target"
+            for child in "$sdk"/*; do
+              ln --symbolic "$child" "$target/''${child##*/}"
+            done
+          fi
+        done
+      '';
+  };
+
+  # Custom button fonts crash NAPS2 at startup when the font cannot be
+  # resolved so we fix that
+  postPatch = ''
+    substituteInPlace NAPS2.Lib/EtoForms/Ui/AboutForm.cs \
+      --replace-fail '_donateButton.Font = new Font(' 'try { _donateButton.Font = new Font(' \
+      --replace-fail 'FontStyle.Italic | FontStyle.Bold);' 'FontStyle.Italic | FontStyle.Bold); } catch {}'
+    substituteInPlace NAPS2.Lib/EtoForms/Layout/C.cs \
+      --replace-fail '_ => button.Font = new Font(button.Font.Family, baseFontSize * 4 / 3));' \
+      '_ => { try { button.Font = new Font(button.Font.Family, baseFontSize * 4 / 3); } catch {} });'
+  ''
+  # Upstream gates the macOS global usings, MAC define, and project/package
+  # references on the net8-macos, so we bump this UP
+  + lib.optionalString isDarwin ''
+    substituteInPlace NAPS2.Images.Mac/NAPS2.Images.Mac.csproj NAPS2.Sdk/NAPS2.Sdk.csproj \
+      --replace-fail net8-macos net9-macos
+  '';
+
+  projectFile =
+    if isDarwin then "NAPS2.App.Mac/NAPS2.App.Mac.csproj" else "NAPS2.App.Gtk/NAPS2.App.Gtk.csproj";
+  nugetDeps = ./deps.json;
+
+  # No TargetFramework override on Darwin: NAPS2.App.Mac is single-TFM, and
+  # forcing TargetFrameworks would make it a cross-targeting outer build
+  # which messes up the linking
+  dotnetFlags = lib.optionals (!isDarwin) [ "-p:TargetFrameworks=net9" ];
+
+  dotnet-sdk = sdk;
+  dotnet-runtime = dotnetCorePackages.runtime_9_0;
   selfContainedBuild = true;
-  runtimeDeps = [
-    gtk3
-    gdk-pixbuf
-    glib
+  executables = [ "naps2" ];
+
+  buildInputs = [
     sane-backends
-    libnotify
     libtiff
-  ];
+  ]
+  ++ lib.optionals isDarwin [
+    apple-sdk_15
+    zlib
+    libiconv
+  ]
+  ++ lib.optionals (!isDarwin) gtkLibs;
 
-  postInstall = ''
-    install -D NAPS2.Setup/config/linux/com.naps2.Naps2.desktop $out/share/applications/com.naps2.Naps2.desktop
-    install -D NAPS2.Lib/Icons/scanner-16-rev0.png $out/share/icons/hicolor/16x16/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-32-rev2.png $out/share/icons/hicolor/32x32/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-48-rev2.png $out/share/icons/hicolor/48x48/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-64-rev2.png $out/share/icons/hicolor/64x64/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-72-rev1.png $out/share/icons/hicolor/72x72/apps/com.naps2.Naps2.png
-    install -D NAPS2.Lib/Icons/scanner-128.png $out/share/icons/hicolor/128x128/apps/com.naps2.Naps2.png
-    case "${stdenv.hostPlatform.system}" in
-      x86_64-linux)
-        chmod a+x $out/lib/naps2/_linux/tesseract
-        ;;
-      aarch64-linux)
-        chmod a+x $out/lib/naps2/_linuxarm/tesseract
-        ;;
-    esac
+  nativeBuildInputs = if isDarwin then [ makeBinaryWrapper ] else [ wrapGAppsHook3 ];
+
+  runtimeDeps = lib.optionals (!isDarwin) (
+    gtkLibs
+    ++ [
+      sane-backends
+      libtiff
+      libnotify
+    ]
+  );
+
+  # The three workload-root variables and Directory.Build.props' NetCoreRoot all
+  # point the workload-pack resolver at the overlaid SDK. So the Xamarin native launcher
+  # properly links against what the apple-sdk-15 omits
+  preConfigure =
+    let
+      customLinkFlags =
+        lib.concatMapStringsSep "\n"
+          (library: ''<_CustomLinkFlags Include="-L${lib.getLib library}/lib" />'')
+          [
+            zlib
+            libiconv
+            darwin.ICU
+          ];
+
+      directoryBuildProps = writeText "Directory.Build.props" ''
+        <Project>
+          <PropertyGroup>
+            <NetCoreRoot>${finalAttrs.passthru.sdkWithMacosWorkload}</NetCoreRoot>
+          </PropertyGroup>
+          <ItemGroup>
+            ${customLinkFlags}
+          </ItemGroup>
+        </Project>
+      '';
+    in
+    lib.optionalString isDarwin ''
+      # The Xamarin linker derives the Xcode bundle from the classic MD_ env var.
+      export MD_APPLE_SDK_ROOT=${finalAttrs.passthru.xcode}
+
+      export DEVELOPER_DIR=$MD_APPLE_SDK_ROOT/Contents/Developer
+      export PATH=$DEVELOPER_DIR/Toolchains/XcodeDefault.xctoolchain/usr/bin:$PATH
+
+      for variable in DOTNET_ROOT DOTNETSDK_WORKLOAD_PACK_ROOTS DOTNETSDK_WORKLOAD_MANIFEST_ROOTS; do
+        export "$variable"=${finalAttrs.passthru.sdkWithMacosWorkload}
+      done
+
+      cp ${directoryBuildProps} Directory.Build.props
+    '';
+
+  # On Darwin the build phase is ALREADY emitting a complete, self-contained
+  # NAPS2.app; also The dotnet fixup hook only
+  # knows the Linux publish layout ($out/lib/naps2), so skip THAT too.
+  dontDotnetFixup = isDarwin;
+  installPhase = lib.optionalString isDarwin ''
+    runHook preInstall
+
+    mkdir --parents $out/bin $out/Applications
+    cp --recursive \
+      NAPS2.App.Mac/bin/Release/net9-macos/${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}/NAPS2.app \
+      $out/Applications/
+    makeBinaryWrapper $out/Applications/NAPS2.app/Contents/MacOS/NAPS2 $out/bin/naps2
+
+    runHook postInstall
   '';
 
+  postInstall =
+    lib.optionalString (!isDarwin) ''
+      install -Dm644 NAPS2.Setup/config/linux/com.naps2.Naps2.desktop -t $out/share/applications
+      chmod a+x $out/lib/naps2/_linux${lib.optionalString stdenv.hostPlatform.isAarch64 "arm"}/tesseract
+    ''
+    + ''
+      for icon in 16:scanner-16-rev0 32:scanner-32-rev2 48:scanner-48-rev2 \
+        64:scanner-64-rev2 72:scanner-72-rev1 128:scanner-128; do
+        size=''${icon%:*}
+        install -Dm644 NAPS2.Lib/Icons/''${icon#*:}.png \
+          $out/share/icons/hicolor/''${size}x$size/apps/com.naps2.Naps2.png
+      done
+    '';
+
   meta = {
     description = "Scan documents to PDF and more, as simply as possible";
     homepage = "https://www.naps2.com";
     changelog = "https://github.com/cyanfish/naps2/blob/master/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ eliandoran ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "naps2";
   };
-
-}
+})
