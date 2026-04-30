From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] locate-dominating-file: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 22:31:04 +0000
Message-ID: <515213.patch.b5b107c44b29@nixpkgs.nixlore.dev>
In-Reply-To: <515213@nixpkgs.nixlore.dev>
References: <515213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515213/commits/b5b107c44b2928d6b686039fc950756272070644
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. The bats test
suite still runs against the source via nativeCheckInputs.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 .../lo/locate-dominating-file/package.nix     | 50 +++++++++----------
 1 file changed, 24 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/lo/locate-dominating-file/package.nix b/pkgs/by-name/lo/locate-dominating-file/package.nix
index d5bbca6851dd..a6751c00f054 100644
--- a/pkgs/by-name/lo/locate-dominating-file/package.nix
+++ b/pkgs/by-name/lo/locate-dominating-file/package.nix
@@ -1,22 +1,21 @@
 {
   bats,
-  bash,
-  fetchFromGitHub,
-  lib,
-  resholve,
   coreutils,
+  fetchFromGitHub,
   getopt,
+  lib,
+  makeWrapper,
+  stdenvNoCC,
 }:
-let
-  version = "0.0.1";
-in
-resholve.mkDerivation {
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "locate-dominating-file";
-  inherit version;
+  version = "0.0.1";
+
   src = fetchFromGitHub {
     owner = "roman";
     repo = "locate-dominating-file";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-gwh6fAw7BV7VFIkQN02QIhK47uxpYheMk64UeLyp2IY=";
   };
 
@@ -26,16 +25,15 @@ resholve.mkDerivation {
     done
   '';
 
-  buildInputs = [
-    getopt
-    coreutils
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     (bats.withLibraries (p: [
       p.bats-support
       p.bats-assert
     ]))
+    coreutils
+    getopt
   ];
 
   doCheck = true;
@@ -51,20 +49,20 @@ resholve.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp src/locate-dominating-file.sh $out/bin/locate-dominating-file
+    install -Dm0755 src/locate-dominating-file.sh $out/bin/locate-dominating-file
 
     runHook postInstall
   '';
 
-  solutions.default = {
-    scripts = [ "bin/locate-dominating-file" ];
-    interpreter = "${bash}/bin/bash";
-    inputs = [
-      coreutils
-      getopt
-    ];
-  };
+  postFixup = ''
+    wrapProgram $out/bin/locate-dominating-file \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          getopt
+        ]
+      }
+  '';
 
   meta = {
     homepage = "https://github.com/roman/locate-dominating-file";
@@ -74,4 +72,4 @@ resholve.mkDerivation {
     platforms = lib.platforms.all;
     mainProgram = "locate-dominating-file";
   };
-}
+})
