From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinysparql: 3.9.2 -> 3.10.0
Date: Thu, 18 Sep 2025 05:48:47 +0000
Message-ID: <443953.patch.41a2afff7c4d@nixpkgs.nixlore.dev>
In-Reply-To: <443953@nixpkgs.nixlore.dev>
References: <443953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443953/commits/41a2afff7c4d787e0d88d7dd72a05141f63fd468
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/tinysparql/-/blob/3.10.0/NEWS
---
 pkgs/by-name/ti/tinysparql/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
index 627fca114f06..a4ea112ef7f6 100644
--- a/pkgs/by-name/ti/tinysparql/package.nix
+++ b/pkgs/by-name/ti/tinysparql/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchurl,
-  fetchpatch2,
   gettext,
   meson,
   mesonEmulatorHook,
@@ -35,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinysparql";
-  version = "3.9.2";
+  version = "3.10.0";
 
   outputs = [
     "out"
@@ -47,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     url =
       with finalAttrs;
       "mirror://gnome/sources/tinysparql/${lib.versions.majorMinor version}/tinysparql-${version}.tar.xz";
-    hash = "sha256-FM4DkCQTXhgQIrzOSxqtLgA3fdnH2BK5g5HM/HVtrY4=";
+    hash = "sha256-+wr5g1XqHbcAdkz0+iRYhKGZyhRe1C7VX5oYxoVSyjA=";
   };
 
   strictDeps = true;
@@ -112,14 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  patches = [
-    (fetchpatch2 {
-      name = "make-dbus-dep-optional.patch";
-      url = "https://gitlab.gnome.org/GNOME/tinysparql/-/commit/31b5a793cd40cdce032e0f7d7c3ef7841c6e3691.patch?full_index=1";
-      hash = "sha256-YoWJEa2bFIjZdPW9pJ3iHTxi0dvveYDjKaDokcIvnj8=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs \
       utils/data-generators/cc/generate
