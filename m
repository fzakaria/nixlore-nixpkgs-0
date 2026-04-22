From: "Armel Cloarec" <armel@armelclo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] phosh-mobile-settings: 0.51.0 -> 0.54.0
Date: Wed, 22 Apr 2026 20:20:22 +0000
Message-ID: <512512.patch.5ff7c23b8920@nixpkgs.nixlore.dev>
In-Reply-To: <512512@nixpkgs.nixlore.dev>
References: <512512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512512/commits/5ff7c23b89207439af3baa14001ab9a4edf57d5e
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index 18bc6927040c..fe228d20af6c 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -28,16 +28,21 @@
   libyaml,
   mobile-broadband-provider-info,
   modemmanager,
+  gobject-introspection,
+  appstream,
+  gst_all_1,
 }:
 
 let
   # Derived from subprojects/gvc.wrap
   gvc = fetchFromGitLab {
     domain = "gitlab.gnome.org";
-    owner = "GNOME";
+    owner = "guidog";
     repo = "libgnome-volume-control";
-    rev = "5f9768a2eac29c1ed56f1fbb449a77a3523683b6";
-    hash = "sha256-gdgTnxzH8BeYQAsvv++Yq/8wHi7ISk2LTBfU8hk12NM=";
+    rev = "d2442f455844e5292cb4a74ffc66ecc8d7595a9f";
+    hash = "sha256-10n441b7m/mvQRdrmEsxGxqjKUWzjGvnzJy256NZN5s=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
   };
   # Derived from subprojects/glibcellbroadcast.wrap
   libcellbroadcast = fetchFromGitLab {
@@ -46,6 +51,8 @@ let
     repo = "cellbroadcastd";
     tag = "v0.0.2";
     hash = "sha256-rs9MoC54sVrs3HK0cbX4msYWA63y+DlDOZ5LboVtW9Y=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
   };
   # Derived from subprojects/libcellbroadcast/subprojects/gvdb.wrap
   gvdb = fetchFromGitLab {
@@ -54,11 +61,13 @@ let
     repo = "gvdb";
     rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
     hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
   };
 in
 stdenv.mkDerivation rec {
   pname = "phosh-mobile-settings";
-  version = "0.51.0";
+  version = "0.54.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -66,7 +75,9 @@ stdenv.mkDerivation rec {
     owner = "Phosh";
     repo = "phosh-mobile-settings";
     rev = "v${version}";
-    hash = "sha256-eIRhxhU+u4cocqyw7ab5BefTp9om5UaiqrJWwN+RtoQ=";
+    hash = "sha256-TuwxzzalNhNJwPmmPJmxsHebzksPYv8jV6K0vYntQIw=";
+    # Workaround for https://github.com/NixOS/nixpkgs/issues/485701
+    forceFetchGit = true;
   };
 
   nativeBuildInputs = [
@@ -77,6 +88,8 @@ stdenv.mkDerivation rec {
     wayland-scanner
     wrapGAppsHook4
     glib.dev
+    gobject-introspection
+    appstream
   ];
 
   buildInputs = [
@@ -97,6 +110,7 @@ stdenv.mkDerivation rec {
     libyaml
     mobile-broadband-provider-info
     modemmanager
+    gst_all_1.gst-plugins-base
   ];
 
   postPatch = ''
