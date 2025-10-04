From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_098/100]_fixup!_gnome-shell:_48.4_=E2=86=92_49.rc?=
Date: Sat, 04 Oct 2025 22:30:22 +0000
Message-ID: <448659.patch.7fb686194517@nixpkgs.nixlore.dev>
In-Reply-To: <448659@nixpkgs.nixlore.dev>
References: <448659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448659/commits/7fb68619451772d3b8e717d27117cf6fb0ab9c99
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 075464550745b5b298ba0d9f98f7f911e25367c0)
---
 pkgs/by-name/gn/gnome-shell/package.nix         | 10 +++++++++-
 pkgs/by-name/gn/gnome-shell/shew-gir-path.patch |  4 ++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 2a0b3b7aa97d..bc2637c68c71 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -61,6 +61,7 @@
   libGL,
   libXi,
   libX11,
+  libxkbcommon,
   libxml2,
 }:
 
@@ -107,6 +108,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://src.fedoraproject.org/rpms/gnome-shell/raw/dcd112d9708954187e7490564c2229d82ba5326f/f/0001-gdm-Work-around-failing-fingerprint-auth.patch";
       hash = "sha256-mgXty5HhiwUO1UV3/eDgWtauQKM0cRFQ0U7uocST25s=";
     })
+
+    # TODO(GNOME 49): drop on next bump
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/1132827ce94449e2812dc2339e282423217bbcc6.patch";
+      hash = "sha256-xXZqossCweCl+kwaqxbiOfe/JiOM8qgGzW+dDXg6v5c=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -156,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL # for egl, required by mutter-clutter
     libXi # required by libmutter
     libX11
+    libxkbcommon
     libxml2
 
     # recording
@@ -185,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs \
       src/data-to-c.py \
-      meson/generate-app-list.py
+      build-aux/generate-app-list.py
 
     # We can generate it ourselves.
     rm -f man/gnome-shell.1
diff --git a/pkgs/by-name/gn/gnome-shell/shew-gir-path.patch b/pkgs/by-name/gn/gnome-shell/shew-gir-path.patch
index 6d888725b5d2..b3a55bcc291e 100644
--- a/pkgs/by-name/gn/gnome-shell/shew-gir-path.patch
+++ b/pkgs/by-name/gn/gnome-shell/shew-gir-path.patch
@@ -1,5 +1,5 @@
---- a/subprojects/shew/src/meson.build
-+++ b/subprojects/shew/src/meson.build
+--- a/subprojects/libshew/src/meson.build
++++ b/subprojects/libshew/src/meson.build
 @@ -13,7 +13,7 @@ shew_sources = [
  libshew = library(full_name,
    sources: shew_sources,
