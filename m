From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gst_all_1.gst-rtsp-server: add withIntrospection flag
Date: Tue, 18 Aug 2026 14:29:39 +0000
Message-ID: <553945.patch.b339a10b239c@nixpkgs.nixlore.dev>
In-Reply-To: <553945@nixpkgs.nixlore.dev>
References: <553945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553945/commits/b339a10b239c021c3eff26ed4c08c774b07e6d59
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/rtsp-server/default.nix   | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
index 80fb883db108..b0c4f678e6ec 100644
--- a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
+++ b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
@@ -3,19 +3,23 @@
   lib,
   fetchurl,
   testers,
+  directoryListingUpdater,
+  apple-sdk_gstreamer,
   meson,
   ninja,
   pkg-config,
   python3,
   gettext,
-  gobject-introspection,
   gst-plugins-base,
   gst-plugins-bad,
   # Checks meson.is_cross_build(), so even canExecute isn't enough.
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   hotdoc,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,10 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     gettext
-    gobject-introspection
     pkg-config
     python3
   ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ]
   ++ lib.optionals enableDocumentation [
     hotdoc
   ];
@@ -62,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     examples = false; # requires many dependencies and probably not useful for our users
     doc = enableDocumentation;
     tests = finalAttrs.finalPackage.doCheck;
+    introspection = withIntrospection;
   };
 
   postPatch = ''
