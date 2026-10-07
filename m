From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] gnuradio: reorder attributes
Date: Wed, 07 Oct 2026 13:45:20 +0000
Message-ID: <571327.patch.9e0284e1edd1@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/9e0284e1edd1c5ca84726fd7de55210b80860a24
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 68 ++++++++++----------
 1 file changed, 34 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index bb4170aa2e9f..6f9b25f23e92 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -337,40 +337,6 @@ stdenv.mkDerivation (finalAttrs: {
     )
   ) featuresInfo;
 
-  passthru = {
-    # Deps that are potentially overridden and are used inside GR plugins - the same version must
-    inherit
-      uhd
-      boost
-      volk
-      libiio
-      libad9361
-      python
-      ;
-    # Used by many gnuradio modules, the same attribute is present in
-    # previous gnuradio versions where there it's log4cpp.
-    logLib = spdlog;
-    inherit (libsForQt5) qwt;
-    # Inherit functions and Nix attribute sets
-    inherit
-      hasFeature
-      featuresInfo
-      ;
-    versionAttr = {
-      major = lib.versions.majorMinor finalAttrs.version;
-      minor = lib.versions.patch finalAttrs.version;
-      patch = lib.elemAt (lib.splitVersion finalAttrs.version) 3;
-    };
-    gnuradioOlder = lib.versionOlder finalAttrs.passthru.versionAttr.major;
-    gnuradioAtLeast = lib.versionAtLeast finalAttrs.passthru.versionAttr.major;
-  }
-  // lib.optionalAttrs (hasFeature "gr-qtgui") {
-    qt = qt5;
-  }
-  // lib.optionalAttrs (hasFeature "gnuradio-companion") {
-    gtk = gtk3;
-  };
-
   # Wrapping is done with an external wrapper
   dontWrapPythonPrograms = true;
   dontWrapQtApps = true;
@@ -433,6 +399,40 @@ stdenv.mkDerivation (finalAttrs: {
     export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
   '';
 
+  passthru = {
+    # Deps that are potentially overridden and are used inside GR plugins - the same version must
+    inherit
+      uhd
+      boost
+      volk
+      libiio
+      libad9361
+      python
+      ;
+    # Used by many gnuradio modules, the same attribute is present in
+    # previous gnuradio versions where there it's log4cpp.
+    logLib = spdlog;
+    inherit (libsForQt5) qwt;
+    # Inherit functions and Nix attribute sets
+    inherit
+      hasFeature
+      featuresInfo
+      ;
+    versionAttr = {
+      major = lib.versions.majorMinor finalAttrs.version;
+      minor = lib.versions.patch finalAttrs.version;
+      patch = lib.elemAt (lib.splitVersion finalAttrs.version) 3;
+    };
+    gnuradioOlder = lib.versionOlder finalAttrs.passthru.versionAttr.major;
+    gnuradioAtLeast = lib.versionAtLeast finalAttrs.passthru.versionAttr.major;
+  }
+  // lib.optionalAttrs (hasFeature "gr-qtgui") {
+    qt = qt5;
+  }
+  // lib.optionalAttrs (hasFeature "gnuradio-companion") {
+    gtk = gtk3;
+  };
+
   meta = {
     description = "Software Defined Radio (SDR) software";
     mainProgram = "gnuradio-config-info";
