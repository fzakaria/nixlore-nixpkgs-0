From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gst_all_1.gstreamermm: add meta.pkgConfigModules and passthru.tests.pkg-config
Date: Mon, 16 Nov 2026 02:11:42 +0000
Message-ID: <588851.patch.6b82836e2349@nixpkgs.nixlore.dev>
In-Reply-To: <588851@nixpkgs.nixlore.dev>
References: <588851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588851/commits/6b82836e234929d8daac3e33559999b6d549952e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/gstreamermm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
index 0251ec05a875..891cfb19c8e8 100644
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
@@ -9,6 +9,7 @@
   gst_all_1,
   gnome,
   apple-sdk_gstreamer,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,12 +59,14 @@ stdenv.mkDerivation (finalAttrs: {
       packageName = "gstreamermm";
       versionPolicy = "odd-unstable";
     };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
     description = "C++ interface for GStreamer";
     homepage = "https://gstreamer.freedesktop.org/bindings/cplusplus.html";
     license = lib.licenses.lgpl21Plus;
+    pkgConfigModules = [ "gstreamermm-1.0" ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ romildo ];
   };
