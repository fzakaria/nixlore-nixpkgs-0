From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_063/100]_libfoundry:_1.0.1_=E2=86=92_1.1.1?=
Date: Thu, 19 Mar 2026 11:26:47 +0000
Message-ID: <501286.patch.1f12b20a77cf@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/1f12b20a77cf0d07f8fe8509ae27a10fb62f28cf
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/foundry/-/compare/1.0.1...1.1.1

Co-authored-by: winston <hey@winston.sh>
---
 pkgs/by-name/li/libfoundry/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfoundry/package.nix b/pkgs/by-name/li/libfoundry/package.nix
index 2b7f769773b4..81cab3fc6ec7 100644
--- a/pkgs/by-name/li/libfoundry/package.nix
+++ b/pkgs/by-name/li/libfoundry/package.nix
@@ -13,9 +13,12 @@
   gtk4,
   gtksourceview5,
   json-glib,
+  libadwaita,
   libdex,
   libgit2,
+  libpanel,
   libpeas2,
+  libsecret,
   libsoup_3,
   libspelling,
   libssh2,
@@ -25,6 +28,7 @@
   meson,
   ninja,
   pkg-config,
+  readline,
   template-glib,
   vte-gtk4,
   webkitgtk_6_0,
@@ -34,7 +38,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfoundry${lib.optionalString withGtk "-gtk"}";
-  version = "1.0.1";
+  version = "1.1.1";
 
   outputs = [
     "out"
@@ -44,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/foundry/${lib.versions.majorMinor finalAttrs.version}/foundry-${finalAttrs.version}.tar.xz";
-    hash = "sha256-wHaJBv6zTdWBmeKFRHOeohe714g+WPJPEjIphryJkzk=";
+    hash = "sha256-RtsNZENsMTYRyv37TKDVzsK5e+fXpfG+fujQFQ1PJcg=";
   };
 
   patches = [
@@ -64,12 +68,16 @@ stdenv.mkDerivation (finalAttrs: {
     editorconfig-core-c
     flatpak
     gom
+    libadwaita
     libgit2
+    libpanel
+    libsecret
     libsoup_3
     libssh2
     libsysprof-capture
     libxml2
     libyaml
+    readline
     template-glib
   ]
   ++ lib.optionals withGtk [
