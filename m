From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimb: 3.7.1 -> 4.0.0
Date: Thu, 29 Oct 2026 02:49:30 +0000
Message-ID: <580354.patch.05b7c436e1e3@nixpkgs.nixlore.dev>
In-Reply-To: <580354@nixpkgs.nixlore.dev>
References: <580354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580354/commits/05b7c436e1e3fb425e19cae89c6b1a20713925c2
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

s
---
 .../networking/browsers/firefox/wrapper.nix        |  2 +-
 pkgs/by-name/vi/vimb-unwrapped/package.nix         | 14 +++++++-------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 3c4b268a3e51..fc4a96d16320 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -322,7 +322,7 @@ let
         lndir
         jq
       ];
-      buildInputs = lib.optionals (!isDarwin) [ browser.gtk3 ];
+      buildInputs = lib.optionals (!isDarwin) [ browser.gtk4 ];
 
       makeWrapperArgs = [
         "--prefix"
diff --git a/pkgs/by-name/vi/vimb-unwrapped/package.nix b/pkgs/by-name/vi/vimb-unwrapped/package.nix
index aebe3b21b93e..ae408863c45d 100644
--- a/pkgs/by-name/vi/vimb-unwrapped/package.nix
+++ b/pkgs/by-name/vi/vimb-unwrapped/package.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   pkg-config,
   libsoup_3,
-  webkitgtk_4_1,
-  gtk3,
+  webkitgtk_6_0,
+  gtk4,
   glib-networking,
   gsettings-desktop-schemas,
   wrapGAppsHook3,
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vimb";
-  version = "3.7.1";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "fanglingsu";
     repo = "vimb";
     tag = finalAttrs.version;
-    hash = "sha256-3h4dTjGQ0Ds2BDG0cUmbNvtEmDuizDJ0BYvpCfMz+I0=";
+    hash = "sha256-L1MYJb6mdGeCmHD1YNhuKUTWcwOUP301AzdbpuZD09A=";
   };
 
   nativeBuildInputs = [
@@ -28,15 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
     libsoup_3
-    webkitgtk_4_1
+    webkitgtk_6_0
     glib-networking
     gsettings-desktop-schemas
   ];
 
   passthru = {
-    inherit gtk3;
+    inherit gtk4;
     applicationName = "Vimb";
   };
 
