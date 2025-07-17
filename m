From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ronn: rename `env` used for `bundlerEnv` to `rubyEnv`
Date: Thu, 17 Jul 2025 21:19:23 +0000
Message-ID: <426211.patch.99c24e994304@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211/commits/99c24e994304b1da7bbab2ec3783678d05032ea8
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env` is now only allowed to be an attribute set in `stdenv.mkDerivation`
---
 pkgs/by-name/ro/ronn/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ro/ronn/package.nix b/pkgs/by-name/ro/ronn/package.nix
index 5c68b9ada796..0e959429ef1a 100644
--- a/pkgs/by-name/ro/ronn/package.nix
+++ b/pkgs/by-name/ro/ronn/package.nix
@@ -7,15 +7,15 @@
   groff,
   callPackage,
 }:
-
-stdenv.mkDerivation rec {
-  pname = "ronn";
-  version = env.gems.ronn-ng.version;
-
-  env = bundlerEnv {
+let
+  rubyEnv = bundlerEnv {
     name = "ronn-gems";
     gemdir = ./.;
   };
+in
+stdenv.mkDerivation {
+  pname = "ronn";
+  version = rubyEnv.gems.ronn-ng.version;
 
   dontUnpack = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/bin
-    makeWrapper ${env}/bin/ronn $out/bin/ronn \
+    makeWrapper ${rubyEnv}/bin/ronn $out/bin/ronn \
       --set PATH ${groff}/bin
 
     runHook postInstall
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
       zimbatm
       nicknovitski
     ];
-    platforms = env.ruby.meta.platforms;
+    platforms = rubyEnv.ruby.meta.platforms;
   };
 }
