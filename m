From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jan: modernize slightly
Date: Tue, 22 Sep 2026 06:19:54 +0000
Message-ID: <565737.patch.b17c7ffe55ae@nixpkgs.nixlore.dev>
In-Reply-To: <565737@nixpkgs.nixlore.dev>
References: <565737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565737/commits/b17c7ffe55aeb6a874c2b6b46c3ae1608b84a323
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ja/jan/package.nix | 30 ++++++++++++++----------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 41dd49280fa2..ed7871c99459 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -11,7 +11,6 @@
 }:
 
 let
-  pname = "Jan";
   version = "0.8.4";
 
   darwin-src = fetchzip {
@@ -25,7 +24,8 @@ let
   };
 
   appimageContents = appimageTools.extract {
-    inherit pname version;
+    pname = "Jan";
+    inherit version;
     src = linux-src;
   };
 
@@ -45,7 +45,8 @@ let
   };
 
   linux = appimageTools.wrapType2 {
-    inherit pname version;
+    pname = "Jan";
+    inherit version;
     src = linux-src;
 
     extraInstallCommands = ''
@@ -53,20 +54,17 @@ let
       cp -r ${appimageContents}/usr/share/icons $out/share
     '';
 
-    extraPkgs =
-      pkgs:
-      lib.optionals cudaSupport (
-        with cudaPackages;
-        [
-          cuda_cudart
-        ]
-      );
+    extraPkgs = pkgs: lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
 
     inherit passthru meta;
   };
 
   darwin = stdenvNoCC.mkDerivation {
-    inherit pname version;
+    pname = "Jan";
+    inherit version;
+
+    strictDeps = true;
+    __structuredAttrs = true;
 
     src = darwin-src;
 
@@ -79,11 +77,11 @@ let
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/Applications/${pname}.app
+      mkdir -p $out/Applications/Jan.app
       mkdir -p $out/bin
-      cp -R $src/. $out/Applications/${pname}.app/
-      if [ -x "$out/Applications/${pname}.app/Contents/MacOS/${pname}" ]; then
-        makeWrapper "$out/Applications/${pname}.app/Contents/MacOS/${pname}" $out/bin/${pname}
+      cp -R $src/. $out/Applications/Jan.app/
+      if [ -x "$out/Applications/Jan.app/Contents/MacOS/Jan" ]; then
+        makeWrapper "$out/Applications/Jan.app/Contents/MacOS/Jan" $out/bin/Jan
       fi
 
       runHook postInstall
