From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] gst_all_1.gst-plugins-bad: specify and test meta.pkgConfigModules
Date: Wed, 12 Aug 2026 11:53:56 +0000
Message-ID: <551844.patch.ebd6f2ef4775@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/ebd6f2ef47751643e973a0a034871cfb960b3eb6
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/bad/default.nix       | 34 ++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index e11b97e1e3e9..3fe7d7883a09 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
+  testers,
   replaceVars,
   meson,
   ninja,
@@ -460,6 +460,11 @@ stdenv.mkDerivation (finalAttrs: {
       lgplOnly = gst-plugins-bad.override {
         enableGplPlugins = false;
       };
+
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
     };
 
     updateScript = directoryListingUpdater { odd-unstable = true; };
@@ -475,6 +480,33 @@ stdenv.mkDerivation (finalAttrs: {
       a real live maintainer, or some actual wide use.
     '';
     license = if enableGplPlugins then lib.licenses.gpl2Plus else lib.licenses.lgpl2Plus;
+    pkgConfigModules = lib.map (m: "gstreamer-${m}-1.0") (
+      [
+        "analytics"
+        "bad-audio"
+        "codecparsers"
+        "insertbin"
+        "mpegts"
+        "mse"
+        "photography"
+        "play"
+        "player"
+        "plugins-bad"
+        "sctp"
+        "transcoder"
+        "webrtc"
+        "webrtc-nice"
+      ]
+      ++ lib.optional (gst-plugins-base.waylandEnabled) "wayland"
+      ++ lib.optional (gst-plugins-base.waylandEnabled && stdenv.hostPlatform.isLinux) "va"
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        "cuda"
+        "hip"
+        "hip-gl"
+      ]
+      ++ lib.optional vulkanSupport "vulkan"
+      ++ lib.optional (vulkanSupport && gst-plugins-base.waylandEnabled) "vulkan-wayland"
+    );
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ tmarkus ];
     identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
