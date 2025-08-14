From: "Armel Cloarec" <armel@armelclo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] phosh-mobile-settings: 0.41.0 -> 0.48.0 Fix Automatic package updates: directoryListingUpdater -> nix-update-script
Date: Thu, 14 Aug 2025 16:31:30 +0000
Message-ID: <433732.patch.b5bd9a647b6f@nixpkgs.nixlore.dev>
In-Reply-To: <433732@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732/commits/b5bd9a647b6f6c7b28d5f8991bf4c20208b6260f
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 33 +++++++++++++++----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index a795eb8e26fd..399ddbb94857 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   nixosTests,
-  directoryListingUpdater,
+  nix-update-script,
   meson,
   ninja,
   pkg-config,
@@ -20,11 +20,26 @@
   json-glib,
   gsound,
   gmobile,
+  gnome-desktop,
+  libpulseaudio,
+  libportal,
+  libportal-gtk4,
+  glib,
 }:
 
+let
+  # Derived from subprojects/gvc.wrap
+  gvc = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libgnome-volume-control";
+    rev = "5f9768a2eac29c1ed56f1fbb449a77a3523683b6";
+    hash = "sha256-gdgTnxzH8BeYQAsvv++Yq/8wHi7ISk2LTBfU8hk12NM=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "phosh-mobile-settings";
-  version = "0.41.0";
+  version = "0.48.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -32,7 +47,7 @@ stdenv.mkDerivation rec {
     owner = "Phosh";
     repo = "phosh-mobile-settings";
     rev = "v${version}";
-    hash = "sha256-t5qngjQcjPltUGbcZ+CF5FbZtZkV/cD3xUhuApQbKHo=";
+    hash = "sha256-XnXwTjZnPlGNUmqizcIQdJ6SmrQ0dq9jNEhNsmDPzyM=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +57,7 @@ stdenv.mkDerivation rec {
     pkg-config
     wayland-scanner
     wrapGAppsHook4
+    glib.dev
   ];
 
   buildInputs = [
@@ -55,22 +71,25 @@ stdenv.mkDerivation rec {
     json-glib
     gsound
     gmobile
+    gnome-desktop
+    libpulseaudio
+    libportal
+    libportal-gtk4
   ];
 
   postPatch = ''
-    # There are no schemas to compile.
-    substituteInPlace meson.build \
-      --replace 'glib_compile_schemas: true' 'glib_compile_schemas: false'
+    ln -s ${gvc} subprojects/gvc
   '';
 
   postInstall = ''
     # this is optional, but without it phosh-mobile-settings won't know about lock screen plugins
     ln -s '${phosh}/lib/phosh' "$out/lib/phosh"
+    glib-compile-schemas "$out/share/glib-2.0/schemas"
   '';
 
   passthru = {
     tests.phosh = nixosTests.phosh;
-    updateScript = directoryListingUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
