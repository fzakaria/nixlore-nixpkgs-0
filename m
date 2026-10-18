From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libx11: 1.8.13 -> 1.8.14
Date: Sun, 18 Oct 2026 18:39:23 +0000
Message-ID: <575706.patch.758d338833fe@nixpkgs.nixlore.dev>
In-Reply-To: <575706@nixpkgs.nixlore.dev>
References: <575706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575706/commits/758d338833fea6fd689f0bac18ecdba78d7af8af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7fb77e13dcfd9196c6bc944972e6ab1bda33339)
---
 pkgs/by-name/li/libx11/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
index aaf77bf3a701..08e2b297af61 100644
--- a/pkgs/by-name/li/libx11/package.nix
+++ b/pkgs/by-name/li/libx11/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libx11";
-  version = "1.8.13";
+  version = "1.8.14";
 
   outputs = [
     "out"
@@ -24,17 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libX11-${finalAttrs.version}.tar.xz";
-    hash = "sha256-aWBvSFwsB8FO9k91t7sybUhYevM3ldmrPmB8C1+U8Rw=";
+    hash = "sha256-u8eMRiFxdGVcKzKxOK0RnzrBX1CAi00LOiZ3pLGvyVA=";
   };
 
-  patches = [
-    # fixes CVE-2026-88806
-    (fetchpatch {
-      url = "https://gitlab.freedesktop.org/xorg/lib/libx11/-/commit/6d4432b13c0b3b6a644c13de9c793a14db48d545.patch";
-      hash = "sha256-ahsf/DYeaOjkd9TcH9ZkfzB9qAaj4jRNi1AGyjoIycY=";
-    })
-  ];
-
   strictDeps = true;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
