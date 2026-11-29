From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtirpc: Use a sourceforge tarball instead of git snapshot
Date: Sun, 29 Nov 2026 21:01:36 +0000
Message-ID: <595222.patch.f38f1809292f@nixpkgs.nixlore.dev>
In-Reply-To: <595222@nixpkgs.nixlore.dev>
References: <595222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595222/commits/f38f1809292fdb11d52179ccc7b06dbc79cd5743
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream git has changed and refuses to send sources.
---
 pkgs/by-name/li/libtirpc/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
index 560039ab7229..da1d83eb9808 100644
--- a/pkgs/by-name/li/libtirpc/package.nix
+++ b/pkgs/by-name/li/libtirpc/package.nix
@@ -2,7 +2,6 @@
   fetchurl,
   lib,
   stdenv,
-  autoreconfHook,
   libkrb5,
 }:
 
@@ -11,11 +10,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.3.7";
 
   src = fetchurl {
-    url = "https://git.linux-nfs.org/?p=steved/libtirpc.git;a=snapshot;h=refs/tags/libtirpc-${
-      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
-    };sf=tgz";
-    hash = "sha256-VGftEr3xzCp8O3oqCjIZozlq599gxN5IsHBRaG37GP4=";
-    name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    url = "mirror://sourceforge/project/libtirpc/libtirpc/${finalAttrs.version}/libtirpc-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-tH06wZ01SeVKBdABmmxABnTacWEjhYz9ttO91wpmxwI=";
   };
 
   outputs = [
@@ -25,7 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.KRB5_CONFIG = "${libkrb5.dev}/bin/krb5-config";
 
-  nativeBuildInputs = [ autoreconfHook ];
   propagatedBuildInputs = [ libkrb5 ];
   strictDeps = true;
 
