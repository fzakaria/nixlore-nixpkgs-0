From: "marcelmanz" <code@marcel.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: add gstreamer core + base plugins to buildInputs
Date: Tue, 04 Aug 2026 14:59:41 +0000
Message-ID: <549174.patch.8262e4455794@nixpkgs.nixlore.dev>
In-Reply-To: <549174@nixpkgs.nixlore.dev>
References: <549174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549174/commits/8262e4455794f46deab574fe5dc9522d4a37a18d
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebKitGTK uses GStreamer for all media pipelines, but cinny-desktop's
wrapper only exposed the tauri-asset-gst-plugin to the runtime. With no
core GStreamer elements available (fakesink, queue, typefind, ...),
WebKit's media pipeline cannot construct and the web process renders
blank: the app shows its UI for ~1s then turns into a white screen.

This also left voice notes unplayable: opusdec/oggdemux (WhatsApp bridges)
and playbin/decodebin are all in gst-plugins-base, which was not on the
plugin path.

Add gstreamer (core) and gst-plugins-base to buildInputs. The gstreamer
setup-hook (addGstreamer1LibPath) prepends each package's
lib/gstreamer-1.0 to GST_PLUGIN_SYSTEM_PATH_1_0 via wrapGAppsHook3, so
the elements become available to the web process. Mirrors the pattern
used by epiphany and other WebKitGTK apps in nixpkgs.

Verified against the built wrapper: coreelements:fakesink,
opus:opusdec, ogg:oggdemux, playback:playbin/decodebin all load with
zero gst-inspect errors.
---
 pkgs/by-name/ci/cinny-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 4654b89dc523..58e7848c0934 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -12,6 +12,7 @@
   openssl,
   glib-networking,
   webkitgtk_4_1,
+  gst_all_1,
   jq,
   moreutils,
   nix-update-script,
@@ -75,6 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib-networking
     openssl
     webkitgtk_4_1
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
   ];
 
   buildNoDefaultFeatures = true;
