From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] mutter: 50.4 -> 50.5
Date: Mon, 28 Sep 2026 13:37:34 +0000
Message-ID: <567877.patch.1388ae3104b5@nixpkgs.nixlore.dev>
In-Reply-To: <567877@nixpkgs.nixlore.dev>
References: <567877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567877/commits/1388ae3104b58ad4eb6f1c965dc4466381885710
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mutter/-/compare/50.4...50.5

The HDR saturation issue [1] was fixed in [2].

[1] https://gitlab.gnome.org/GNOME/mutter/-/work_items/4952
[2] https://gitlab.gnome.org/GNOME/mutter/-/commit/bd90edfcdaf5846e35a523b4ed5d315d34bd45a5

Not-cherry-picked-because: GNOME 50.5 will only reach stable
---
 pkgs/by-name/mu/mutter/package.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 3681cb526685..71baf398ab28 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -1,6 +1,5 @@
 {
   fetchurl,
-  fetchpatch,
   runCommand,
   lib,
   stdenv,
@@ -72,7 +71,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mutter";
-  version = "50.4";
+  version = "50.5";
 
   outputs = [
     "out"
@@ -83,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/mutter/${lib.versions.major finalAttrs.version}/mutter-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Jz0zyHWry0tsvqP07ARdGBVfvFEMNSH8fkeSY3ExCYg=";
+    hash = "sha256-cvpaeDR7A6bpmifb21+lzDs4iyPupzzkUBKBjbmLeUE=";
   };
 
   mesonFlags = [
@@ -184,17 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]))
   ];
 
-  patches = [
-    # Fix HDR corruption by reverting this commit. See:
-    # - https://gitlab.gnome.org/GNOME/mutter/-/work_items/4952
-    # - https://gitlab.gnome.org/GNOME/mutter/-/work_items/4967
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/a1ae71798ef1ab2e0d2f753f5c98b38b1039b056.patch";
-      hash = "sha256-J2eKhM3YEFEVmcpMq2SxSOsPeEWrJTv+UcBDO+gRC4M=";
-      revert = true;
-    })
-  ];
-
   postPatch = ''
     patchShebangs src/backends/native/gen-default-modes.py
 
