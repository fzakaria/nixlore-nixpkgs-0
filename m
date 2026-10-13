From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutter: 50.4 -> 50.5
Date: Tue, 13 Oct 2026 19:17:00 +0000
Message-ID: <573727.patch.49cca9177ce7@nixpkgs.nixlore.dev>
In-Reply-To: <573727@nixpkgs.nixlore.dev>
References: <573727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573727/commits/49cca9177ce7d1bf5a89fdf9ae3d64a48ecfe39f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mutter/-/compare/50.4...50.5

This fixes CVE-2026-108094 [1] via [2].

The HDR saturation issue [3] was fixed in [4].

[1] https://bugzilla.redhat.com/show_bug.cgi?id=2549511
[2] https://gitlab.gnome.org/GNOME/mutter/-/commit/2a65d1c4b84289c8c917abf42608e18845848821
[3] https://gitlab.gnome.org/GNOME/mutter/-/work_items/4952
[4] https://gitlab.gnome.org/GNOME/mutter/-/commit/bd90edfcdaf5846e35a523b4ed5d315d34bd45a5
---
 pkgs/by-name/mu/mutter/package.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 5d46790045c1..bbb61ad35838 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -1,6 +1,5 @@
 {
   fetchurl,
-  fetchpatch,
   runCommand,
   lib,
   stdenv,
@@ -73,7 +72,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mutter";
-  version = "50.4";
+  version = "50.5";
 
   outputs = [
     "out"
@@ -84,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/mutter/${lib.versions.major finalAttrs.version}/mutter-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Jz0zyHWry0tsvqP07ARdGBVfvFEMNSH8fkeSY3ExCYg=";
+    hash = "sha256-cvpaeDR7A6bpmifb21+lzDs4iyPupzzkUBKBjbmLeUE=";
   };
 
   mesonFlags = [
@@ -185,17 +184,6 @@ stdenv.mkDerivation (finalAttrs: {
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
 
