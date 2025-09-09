From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.lomiri: Switch off of pinned Mir 2.15
Date: Tue, 09 Sep 2025 20:29:53 +0000
Message-ID: <441580.patch.c24089df77d0@nixpkgs.nixlore.dev>
In-Reply-To: <441580@nixpkgs.nixlore.dev>
References: <441580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441580/commits/c24089df77d088efac7f68ef4a16899ead92c10d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/applications/lomiri/default.nix        | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
index 8446ece91183..dc4022aecdf8 100644
--- a/pkgs/desktops/lomiri/applications/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri/default.nix
@@ -42,7 +42,7 @@
   lomiri-thumbnailer,
   lomiri-ui-toolkit,
   maliit-keyboard,
-  mir_2_15,
+  mir,
   nixos-icons,
   pam,
   pkg-config,
@@ -71,6 +71,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # Newer Mir dropped EDID descriptor information, will be ported to libdisplay-info eventually
+    (fetchpatch {
+      name = "0001-lomiri-DisplayConfigurationStorage-drop-use-of-descriptors.patch";
+      url = "https://gitlab.com/ubports/development/core/lomiri/-/commit/7e3001f3546e20f22aa7d0dc887a83ded1d611b7.patch";
+      hash = "sha256-ttlWYbay3/YgImNsx/eejvAE1S891yN5bJOvG4cZTQg=";
+    })
+
     # Fix broken multimedia suspend due to missing media-hub
     (fetchpatch {
       name = "2012-lomiri-dont-suspend-apps.patch";
@@ -119,8 +126,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     # Written with a different qtmir branch in mind, but different branch breaks compat with some patches
+    # Modern new needs C++20 for concept and requires
     substituteInPlace CMakeLists.txt \
-      --replace-fail 'qt5mir2server' 'qtmirserver'
+      --replace-fail 'qt5mir2server' 'qtmirserver' \
+      --replace-fail 'CMAKE_CXX_STANDARD 17' 'CMAKE_CXX_STANDARD 20'
 
     # Need to replace prefix
     substituteInPlace data/systemd-user/CMakeLists.txt \
@@ -184,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri-system-settings-unwrapped
     lomiri-ui-toolkit
     maliit-keyboard
-    mir_2_15
+    mir
     pam
     properties-cpp
     protobuf
