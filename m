From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: add withWebView option
Date: Mon, 08 Jun 2026 15:47:36 +0000
Message-ID: <529575.patch.028570b28671@nixpkgs.nixlore.dev>
In-Reply-To: <529575@nixpkgs.nixlore.dev>
References: <529575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529575/commits/028570b28671e3a41d7ffc22171ffb40b27c71cf
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://discourse.nixos.org/t/freerdp-webview-aad/78119.
---
 pkgs/by-name/fr/freerdp/package.nix | 32 +++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index babe7ce7d317..43afea6a84d5 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -49,6 +49,10 @@
   sdl3,
   sdl3-ttf,
   sdl3-image,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  glib-networking,
+  gst_all_1,
   systemd,
   libjpeg_turbo,
   libkrb5,
@@ -58,6 +62,7 @@
   withUnfree ? false,
   withWaylandSupport ? false,
   withSDL2 ? false,
+  withWebView ? false,
   makeWrapper,
 
   # tries to compile and run generate_argument_docbook.c
@@ -67,7 +72,14 @@
   remmina,
   nix-update-script,
 }:
-
+let
+  webview = fetchFromGitHub {
+    owner = "akallabeth";
+    repo = "webview";
+    rev = "2a0a1303c5e8c9c5b73fa9e461739042ebdabe6f"; # https://github.com/akallabeth/webview/commits/navigation-listener/
+    hash = "sha256-gT6lZCA++dbQZMWwbAfZyJqJ6hEIm7SW7eKLAWDLS/U=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
   version = "3.26.0";
@@ -97,6 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString nocaps ''
     substituteInPlace "libfreerdp/locale/keyboard_xkbfile.c" \
       --replace-fail "RDP_SCANCODE_CAPSLOCK" "RDP_SCANCODE_LCONTROL"
+  ''
+  + lib.optionalString withWebView ''
+    mkdir -p external
+    ln -s ${webview} external/webview
   '';
 
   nativeBuildInputs = [
@@ -107,6 +123,9 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
     writableTmpDirAsHomeHook
     makeWrapper
+  ]
+  ++ lib.optionals withWebView [
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -160,6 +179,15 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
     SDL2_image
   ]
+  ++ lib.optionals withWebView [
+    webkitgtk_4_1
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-libav
+  ]
   ++ lib.optionals withUnfree [
     faac
   ];
@@ -187,7 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
       WITH_PCSC = pcsclite != null;
       WITH_PULSE = libpulseaudio != null;
       WITH_SERVER = buildServer;
-      WITH_WEBVIEW = false; # avoid introducing webkit2gtk-4.0
+      WITH_WEBVIEW = withWebView;
       WITH_VAAPI = false; # false is recommended by upstream
     }
     // lib.filterAttrs (name: value: value) {
