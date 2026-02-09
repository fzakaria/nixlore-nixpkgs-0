From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/51] tiscamera: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:58 +0000
Message-ID: <488870.patch.c29a74bc7e8f@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/c29a74bc7e8f99a0179bce6623be433913da705b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiscamera/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ti/tiscamera/package.nix b/pkgs/by-name/ti/tiscamera/package.nix
index ba2ccf7016f0..1d7856dd6fc3 100644
--- a/pkgs/by-name/ti/tiscamera/package.nix
+++ b/pkgs/by-name/ti/tiscamera/package.nix
@@ -112,19 +112,24 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
-  env.CXXFLAGS = "-include cstdint";
-
   doCheck = true;
 
   # gstreamer tests requires, besides gst-plugins-bad, plugins installed by this expression.
   checkPhase = "ctest --force-new-ctest-process -E gstreamer";
 
-  # wrapGAppsHook3: make sure we add ourselves to the introspection
-  # and gstreamer paths.
-  GI_TYPELIB_PATH = "${placeholder "out"}/lib/girepository-1.0";
-  GST_PLUGIN_SYSTEM_PATH_1_0 = "${placeholder "out"}/lib/gstreamer-1.0";
+  env = {
+    # wrapGAppsHook3: make sure we add ourselves to the introspection
+    # and gstreamer paths.
+    GI_TYPELIB_PATH = "${placeholder "out"}/lib/girepository-1.0";
+    GST_PLUGIN_SYSTEM_PATH_1_0 = "${placeholder "out"}/lib/gstreamer-1.0";
+
+    QT_PLUGIN_PATH = lib.optionalString withGui "${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}";
 
-  QT_PLUGIN_PATH = lib.optionalString withGui "${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}";
+    CXXFLAGS = toString [
+      "-include"
+      "cstdint"
+    ];
+  };
 
   dontWrapQtApps = true;
 
