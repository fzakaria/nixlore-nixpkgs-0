From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: use `finalAttrs` pattern
Date: Thu, 09 Apr 2026 06:20:37 +0000
Message-ID: <508200.patch.a3bbcde2bb06@nixpkgs.nixlore.dev>
In-Reply-To: <508200@nixpkgs.nixlore.dev>
References: <508200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508200/commits/a3bbcde2bb061a1a25a1eee9f182225c87e5c5d7
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to override the version in an overlay.
---
 pkgs/by-name/zs/zsh/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index cd90c2a472a6..fda96e5f40e5 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -16,13 +16,9 @@
   nixosTests,
 }:
 
-let
-  version = "5.9";
-in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zsh";
-  inherit version;
+  version = "5.9";
   outputs = [
     "out"
     "doc"
@@ -31,7 +27,7 @@ stdenv.mkDerivation {
   ];
 
   src = fetchurl {
-    url = "mirror://sourceforge/zsh/zsh-${version}.tar.xz";
+    url = "mirror://sourceforge/zsh/zsh-${finalAttrs.version}.tar.xz";
     sha256 = "sha256-m40ezt1bXoH78ZGOh2dSp92UjgXBoNuhCrhjhC1FrNU=";
   };
 
@@ -162,9 +158,9 @@ stdenv.mkDerivation {
         }
         mv $out/etc/zshenv $out/etc/zshenv_zwc_is_used
 
-        rm $out/bin/zsh-${version}
+        rm $out/bin/zsh-${finalAttrs.version}
         mkdir -p $out/share/doc/
-        mv $out/share/zsh/htmldoc $out/share/doc/zsh-$version
+        mv $out/share/zsh/htmldoc $out/share/doc/zsh-${finalAttrs.version}
   '';
   # XXX: patch zsh to take zwc if newer _or equal_
 
@@ -198,4 +194,4 @@ stdenv.mkDerivation {
       inherit (nixosTests) oh-my-zsh;
     };
   };
-}
+})
