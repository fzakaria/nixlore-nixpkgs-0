From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-zlib: cleanup
Date: Fri, 27 Feb 2026 03:31:49 +0000
Message-ID: <494567.patch.e781d6b2b63a@nixpkgs.nixlore.dev>
In-Reply-To: <494567@nixpkgs.nixlore.dev>
References: <494567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494567/commits/e781d6b2b63adf8eb33dfb696382b8fd1322b5ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-zlib/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gu/guile-zlib/package.nix b/pkgs/by-name/gu/guile-zlib/package.nix
index afc64a959ee6..7e198a40bb13 100644
--- a/pkgs/by-name/gu/guile-zlib/package.nix
+++ b/pkgs/by-name/gu/guile-zlib/package.nix
@@ -1,10 +1,10 @@
 {
-  stdenv,
-  lib,
-  fetchFromGitea,
   autoreconfHook,
-  pkg-config,
+  fetchFromGitea,
   guile,
+  lib,
+  pkg-config,
+  stdenv,
   texinfo,
   zlib,
 }:
@@ -17,20 +17,20 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "notabug.org";
     owner = "guile-zlib";
     repo = "guile-zlib";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-aaZhwHimQq408DNtHy442kh/EYdRdxP0Z1tQGDKmkmc=";
   };
 
   strictDeps = true;
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+  propagatedBuildInputs = [ zlib ];
+  buildInputs = [ guile ];
   nativeBuildInputs = [
     autoreconfHook
     guile
     pkg-config
     texinfo
   ];
-  buildInputs = [ guile ];
-  propagatedBuildInputs = [ zlib ];
-  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
   doCheck = false; # Tests failing, disable for right now
 
@@ -39,6 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://notabug.org/guile-zlib/guile-zlib";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
-    platforms = guile.meta.platforms;
+    inherit (guile.meta) platforms;
   };
 })
