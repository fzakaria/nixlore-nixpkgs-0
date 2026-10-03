From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cline: 3.0.65 -> 3.0.68
Date: Sat, 03 Oct 2026 11:14:10 +0000
Message-ID: <569757.patch.ad9087fb306a@nixpkgs.nixlore.dev>
In-Reply-To: <569757@nixpkgs.nixlore.dev>
References: <569757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569757/commits/ad9087fb306ad88f0f9a7bff8ba3e2ce2c08f8e0
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin tests require networking access
---
 pkgs/by-name/cl/cline/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
index b679da9376d8..f296e4e8dcf2 100644
--- a/pkgs/by-name/cl/cline/package.nix
+++ b/pkgs/by-name/cl/cline/package.nix
@@ -70,7 +70,7 @@ let
       # paths from the source it was built from.
       dontFixup = true;
 
-      outputHash = "sha256-cDZ7Ad87n/IlVqOqRTrZjaPUMilHiP7g4M0/K5tRoyM=";
+      outputHash = "sha256-vHd1Uh5JUa+LgPyToRfWkpfgz+Y3JFWNvlHYEEQF2Dc=";
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
     };
@@ -83,7 +83,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cline";
-  version = "3.0.65";
+  version = "3.0.68";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -92,7 +92,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "cline";
     repo = "cline";
     tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-9Mw9hFPVaAE833vfwqYDIHDa8bjIu+xUwQ5p7l7Fdm8=";
+    hash = "sha256-Codwrt9ByARSal/A7UrtUG0edyHl9ePDzVYMALyf+1s=";
   };
 
   node_modules = nodeModules finalAttrs;
@@ -162,6 +162,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # Bun-compiled executables do not survive stripping.
   dontStrip = true;
 
+  # darwin tests require network
+  __darwinAllowLocalNetworking = true;
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
