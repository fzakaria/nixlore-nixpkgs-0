From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torcs: make it build on hydra, clean up derivation
Date: Thu, 05 Feb 2026 20:17:14 +0000
Message-ID: <487209.c3855978817@nixpkgs.nixlore.dev>
In-Reply-To: <487209@nixpkgs.nixlore.dev>
References: <487209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487209#issuecomment-3855978817
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the `hydraPlatforms` change, as well as a comment explaining why the split exists and changing the description of the `torcs-without-data` to explain the `-without-data` part.
```diff
diff --git a/pkgs/by-name/to/torcs/package.nix b/pkgs/by-name/to/torcs/package.nix
index c854a9213717..e35e35932e0b 100644
--- a/pkgs/by-name/to/torcs/package.nix
+++ b/pkgs/by-name/to/torcs/package.nix
@@ -4,6 +4,10 @@
   torcs-without-data,
 }:
 let
+  # This package is split into two parts because the complete package includes
+  # the game data, which takes up a lot of space and is not worth serving from
+  # the official cache. The compiled program gets built by Hydra and cached,
+  # while the game data does not and gets handled locally instead.
   torcs-data = stdenv.mkDerivation (finalAttrs: {
     pname = "torcs-data";
     inherit (torcs-without-data)
@@ -27,7 +31,6 @@ symlinkJoin {
   pname = "torcs";
   inherit (torcs-without-data)
     version
-    meta
     ;
 
   paths = [
@@ -40,4 +43,9 @@ symlinkJoin {
     substituteInPlace $out/bin/torcs \
       --replace-fail "${torcs-without-data}" "$out"
   '';
+
+  meta = torcs-without-data.meta // {
+    description = "Car racing game";
+    hydraPlatforms = [ ];
+  };
 }
diff --git a/pkgs/by-name/to/torcs/without-data.nix b/pkgs/by-name/to/torcs/without-data.nix
index c521b0e1fa0f..5c3a1968b333 100644
--- a/pkgs/by-name/to/torcs/without-data.nix
+++ b/pkgs/by-name/to/torcs/without-data.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    description = "Car racing game";
+    description = "Car racing game (does not come with the game data required to run)";
     homepage = "https://torcs.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ pixel-87 ];
```
