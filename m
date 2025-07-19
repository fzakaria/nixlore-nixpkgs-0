From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haunt: fetch git source instead of tarball
Date: Sat, 19 Jul 2025 16:57:09 +0000
Message-ID: <426709.patch.2607788438eb@nixpkgs.nixlore.dev>
In-Reply-To: <426709@nixpkgs.nixlore.dev>
References: <426709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426709/commits/2607788438eb47e20303dce4b85916ad0a1c4655
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces the `texinfo` dependency for building documentation and
replaces `fetchurl` with `fetchgit` for tagged releases.
---
 pkgs/by-name/ha/haunt/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/haunt/package.nix b/pkgs/by-name/ha/haunt/package.nix
index 15ef93f31ec7..921e7ed49fdf 100644
--- a/pkgs/by-name/ha/haunt/package.nix
+++ b/pkgs/by-name/ha/haunt/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
   autoreconfHook,
+  texinfo,
   guile,
   guile-commonmark,
   guile-reader,
@@ -14,15 +15,17 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "haunt";
   version = "0.3.0";
 
-  src = fetchurl {
-    url = "https://files.dthompson.us/haunt/haunt-${finalAttrs.version}.tar.gz";
-    hash = "sha256-mLq+0GvlSgZsPryUQQqR63zEg2fpTVKBMdO6JxSZmSs=";
+  src = fetchgit {
+    url = "https://git.dthompson.us/haunt.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i6MI0eaRiA/JNgkIBJGLAsqMnyJz47aavyD6kOL7sqU=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     makeBinaryWrapper
     pkg-config
+    texinfo
   ];
 
   buildInputs = [
