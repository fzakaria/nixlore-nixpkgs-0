From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jan: refactor
Date: Mon, 29 Jun 2026 18:15:13 +0000
Message-ID: <536752.patch.a8b1a80a6af6@nixpkgs.nixlore.dev>
In-Reply-To: <536752@nixpkgs.nixlore.dev>
References: <536752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536752/commits/a8b1a80a6af6a775db6e00423749b510904040d1
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/ja/jan/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 932c973d6547..ac966ff0ab6c 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -33,9 +33,10 @@ let
 
   meta = {
     changelog = "https://github.com/janhq/jan/releases/tag/v${version}";
-    description = "Jan is an open source alternative to ChatGPT that runs 100% offline on your computer";
+    description = "Open source alternative to ChatGPT that runs 100% offline on your computer";
     homepage = "https://github.com/janhq/jan";
     license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "Jan";
     maintainers = with lib.maintainers; [ dfjay ];
     platforms =
@@ -62,22 +63,16 @@ let
   };
 
   darwin = stdenv.mkDerivation {
-    inherit
-      pname
-      version
-      passthru
-      meta
-      ;
+    inherit pname version;
 
     src = darwin-src;
 
-    dontUnpack = true;
-
-    sourceRoot = "${pname}.app";
     nativeBuildInputs = [
       makeWrapper
     ];
 
+    dontUnpack = true;
+
     installPhase = ''
       runHook preInstall
 
@@ -90,6 +85,8 @@ let
 
       runHook postInstall
     '';
+
+    inherit passthru meta;
   };
 in
 if stdenv.hostPlatform.isDarwin then darwin else linux
