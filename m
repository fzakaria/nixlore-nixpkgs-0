From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_074/100]_snapshot:_48.0.1_=E2=86=92_49.rc?=
Date: Sat, 06 Sep 2025 17:35:38 +0000
Message-ID: <440720.patch.24b0e245309c@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/24b0e245309c2ed89015182362175d8cb13c6ccc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/snapshot/-/compare/48.0.1...49.rc

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/sn/snapshot/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snapshot/package.nix b/pkgs/by-name/sn/snapshot/package.nix
index 9bc4466f3252..8fd1f8bc095f 100644
--- a/pkgs/by-name/sn/snapshot/package.nix
+++ b/pkgs/by-name/sn/snapshot/package.nix
@@ -19,6 +19,7 @@
   gtk4,
   libadwaita,
   libcamera,
+  lcms2,
   libseccomp,
   pipewire,
   gnome,
@@ -26,16 +27,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snapshot";
-  version = "48.0.1";
+  version = "49.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/snapshot/${lib.versions.major finalAttrs.version}/snapshot-${finalAttrs.version}.tar.xz";
-    hash = "sha256-OTF2hZogt9I138MDAxuiDGhkQRBpiNyRHdkbe21m4f0=";
+    hash = "sha256-S7ivkP/sn/MmIS8ElqA336J3/v6fj5sPAWYpQQ3hK0M=";
   };
 
   patches = [
     # Fix paths in glycin library
-    libglycin.passthru.glycinPathsPatch
+    libglycin.passthru.glycin3PathsPatch
   ];
 
   cargoVendorDir = "vendor";
@@ -63,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
     libcamera # for the gstreamer plugin
+    lcms2
     libseccomp
     pipewire # for device provider
   ];
