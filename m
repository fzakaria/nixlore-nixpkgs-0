From: "Alessandro Di Federico" <ale.nix@clearmind.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uclibc-ng: switch to GitHub
Date: Wed, 14 Oct 2026 22:13:09 +0000
Message-ID: <574175.patch.810afc3eaf94@nixpkgs.nixlore.dev>
In-Reply-To: <574175@nixpkgs.nixlore.dev>
References: <574175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574175/commits/810afc3eaf942f0636163dfd8ab901c8d4e122b5
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently uclibc-ng.org has had issues.
The maintainer, Waldemar Brodkorb <wbx@openadk.org>, suggest to use the
official GitHub mirror.

Fixes uclibc-ng part of #565384.
---
 pkgs/by-name/uc/uclibc-ng/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index d6ab5867b81d..bb7ec4230d17 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoLibc,
   buildPackages,
-  fetchurl,
+  fetchFromGitHub,
   gitUpdater,
   linuxHeaders,
   libiconvReal,
@@ -71,9 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "uclibc-ng";
   version = "1.0.59";
 
-  src = fetchurl {
-    url = "https://downloads.uclibc-ng.org/releases/${finalAttrs.version}/uClibc-ng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hsbxWXG/sUFWhQ8uNpBtrFpp33s+aIIW0a6gnS21QXQ=";
+  src = fetchFromGitHub {
+    owner = "wbx-github";
+    repo = "uclibc-ng";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-x5uQlzxkO+sRBYQCYX016iGT0VgjYu0U1vHlnS3it50=";
   };
 
   configurePhase = ''
@@ -124,10 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     # link to.
     libiconv = libiconvReal;
 
-    updateScript = gitUpdater {
-      url = "https://git.uclibc-ng.org/git/uclibc-ng.git";
-      rev-prefix = "v";
-    };
+    updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
   meta = {
