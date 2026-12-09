From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] replace: remove unnecessary string escapes
Date: Wed, 09 Dec 2026 20:18:38 +0000
Message-ID: <600007.patch.83651fee6fb5@nixpkgs.nixlore.dev>
In-Reply-To: <600007@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007/commits/83651fee6fb50d5c6cea258e597527ad7c83aacd
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change to the output derivation.
---
 pkgs/by-name/re/replace/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
index 1d8550f4870f..7c5ba0f90823 100644
--- a/pkgs/by-name/re/replace/package.nix
+++ b/pkgs/by-name/re/replace/package.nix
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [
-    "TREE=\$(out)"
-    "MANTREE=\$(TREE)/share/man"
+    "TREE=$(out)"
+    "MANTREE=$(TREE)/share/man"
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
@@ -28,8 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed -e "s@/bin/mv@$(type -P mv)@" -i replace.h
   '';
 
-  preInstall = "mkdir -p \$out/share/man";
-  postInstall = "mv \$out/bin/replace \$out/bin/replace-literal";
+  preInstall = "mkdir -p $out/share/man";
+  postInstall = "mv $out/bin/replace $out/bin/replace-literal";
 
   patches = [ ./malloc.patch ];
 
