From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gst_all_1.gst-rtsp-server: specify and test pkgConfigModules
Date: Tue, 18 Aug 2026 14:29:36 +0000
Message-ID: <553945.patch.a8ed164fe8b0@nixpkgs.nixlore.dev>
In-Reply-To: <553945@nixpkgs.nixlore.dev>
References: <553945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553945/commits/a8ed164fe8b0f40a82fc12cc5e8ab5c93b151c77
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/rtsp-server/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
index 742fbc362821..6599658ec383 100644
--- a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
+++ b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  testers,
   meson,
   ninja,
   pkg-config,
@@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = directoryListingUpdater { odd-unstable = true; };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
@@ -81,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       A library on top of GStreamer for building an RTSP server.
     '';
+    pkgConfigModules = [ "gstreamer-rtsp-server-1.0" ];
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ bkchr ];
