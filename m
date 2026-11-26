From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] am2rlauncher: build with .NET 10
Date: Thu, 26 Nov 2026 17:56:26 +0000
Message-ID: <593743.patch.56163b9c6ac9@nixpkgs.nixlore.dev>
In-Reply-To: <593743@nixpkgs.nixlore.dev>
References: <593743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593743/commits/56163b9c6ac96465870bbd83cb7947e8c4e8f78c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/am2rlauncher/deps.json   | 20 --------------------
 pkgs/by-name/am/am2rlauncher/package.nix |  7 ++++++-
 2 files changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/am/am2rlauncher/deps.json b/pkgs/by-name/am/am2rlauncher/deps.json
index 4745af70d122..32d34b036b42 100644
--- a/pkgs/by-name/am/am2rlauncher/deps.json
+++ b/pkgs/by-name/am/am2rlauncher/deps.json
@@ -59,11 +59,6 @@
     "version": "1.1.0",
     "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "5.0.0",
-    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
-  },
   {
     "pname": "Microsoft.Win32.Registry",
     "version": "5.0.0",
@@ -84,11 +79,6 @@
     "version": "3.24.24.95",
     "hash": "sha256-YhltIz1jisJqR2ZxvbYy0ybi4oGw6qR2SkjF/2aWiBQ="
   },
-  {
-    "pname": "System.Buffers",
-    "version": "4.4.0",
-    "hash": "sha256-KTxAhYawFG2V5VX1jw3pzx3IrQXRgn1TsvgjPgxAbqA="
-  },
   {
     "pname": "System.Buffers",
     "version": "4.5.1",
@@ -129,11 +119,6 @@
     "version": "4.4.0",
     "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
   },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "4.5.0",
-    "hash": "sha256-g9jIdQtXSAhY+ezQtYNgHEUoQR3HzznHs3JMzD9bip4="
-  },
   {
     "pname": "System.Runtime.CompilerServices.Unsafe",
     "version": "4.5.3",
@@ -174,11 +159,6 @@
     "version": "6.0.0",
     "hash": "sha256-/MMvtFWGN/vOQfjXdOhet1gsnMgh6lh5DCHimVsnVEs="
   },
-  {
-    "pname": "System.Security.Principal.Windows",
-    "version": "4.5.0",
-    "hash": "sha256-BkUYNguz0e4NJp1kkW7aJBn3dyH9STwB5N8XqnlCsmY="
-  },
   {
     "pname": "System.Security.Principal.Windows",
     "version": "5.0.0",
diff --git a/pkgs/by-name/am/am2rlauncher/package.nix b/pkgs/by-name/am/am2rlauncher/package.nix
index 8c18518046d8..70eed791b82c 100644
--- a/pkgs/by-name/am/am2rlauncher/package.nix
+++ b/pkgs/by-name/am/am2rlauncher/package.nix
@@ -57,7 +57,7 @@ buildDotnetModule {
     hash = "sha256-bXUBw8XN3iR3UL1vvTsBqnnnJGxMIxFCg1tVVyAxRPw=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
   projectFile = "AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj";
 
   nugetDeps = ./deps.json;
@@ -86,6 +86,11 @@ buildDotnetModule {
     ./am2r-run-binary.patch
   ];
 
+  postPatch = ''
+    substituteInPlace AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj \
+      --replace-fail '<TargetFramework>net8.0</' '<TargetFramework>net10.0</'
+  '';
+
   dotnetFlags = [
     ''-p:DefineConstants="NOAPPIMAGE;NOAUTOUPDATE;PATCHOPENSSL"''
   ];
