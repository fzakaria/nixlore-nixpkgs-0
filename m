From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linenoise: only export static or shared, fix name on macOS
Date: Thu, 17 Sep 2026 11:11:01 +0000
Message-ID: <564177.patch.9a462e04387c@nixpkgs.nixlore.dev>
In-Reply-To: <564177@nixpkgs.nixlore.dev>
References: <564177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564177/commits/9a462e04387c77b8eb6dcb3ab528f00ffcf8520c
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linenoise/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/linenoise/package.nix b/pkgs/by-name/li/linenoise/package.nix
index 8192e1af23a1..645a9b7ecf0e 100644
--- a/pkgs/by-name/li/linenoise/package.nix
+++ b/pkgs/by-name/li/linenoise/package.nix
@@ -3,9 +3,12 @@
   stdenv,
   fetchFromGitHub,
   validatePkgConfig,
-  fixDarwinDylibNames,
 }:
 
+let
+  inherit (stdenv.hostPlatform) isStatic isDarwin extensions;
+  libName = "liblinenoise${if isStatic then ".a" else extensions.sharedLibrary}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "linenoise";
   version = "2.0";
@@ -19,15 +22,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     validatePkgConfig
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+  ];
 
   buildPhase = ''
     runHook preBuild
 
     $CC -c -o linenoise.o linenoise.c
-    $CC -shared -o liblinenoise.so linenoise.o
-    $AR rcs liblinenoise.a linenoise.o
+    ${
+      if isStatic then
+        "$AR rcs"
+      else
+        "$CC ${
+          if isDarwin then "-dynamiclib -install_name $out/lib/" else "-shared -Wl,-soname,"
+        }${libName} -o"
+    } ${libName} linenoise.o
 
     runHook postBuild
   '';
@@ -35,10 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -d $out/lib/pkgconfig $out/include
-    install -m644 linenoise.h     $out/include/
-    install -m644 liblinenoise.a  $out/lib/
-    install -m644 liblinenoise.so $out/lib/
+    install -d $out/lib/pkgconfig
+    install -Dm644 linenoise.h -t $out/include
+    install -Dm${if isStatic then "644" else "755"} ${libName} -t $out/lib
     substituteAll ${./linenoise.pc.in} $out/lib/pkgconfig/linenoise.pc
 
     runHook postInstall
