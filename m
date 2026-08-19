From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gst_all_1.gst-rtsp-server: add withIntrospection flag
Date: Wed, 19 Aug 2026 11:19:00 +0000
Message-ID: <554253.patch.06e9afddb38c@nixpkgs.nixlore.dev>
In-Reply-To: <554253@nixpkgs.nixlore.dev>
References: <554253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554253/commits/06e9afddb38cc406c9ad5c51f01cfa033cde20a1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/rtsp-server/default.nix   | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
index 78eb82e22986..869bb93129a2 100644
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
