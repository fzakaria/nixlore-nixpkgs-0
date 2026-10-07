From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] gnuradio: simplify with lib helpers
Date: Wed, 07 Oct 2026 13:45:18 +0000
Message-ID: <571327.patch.1d5b56ecb0d8@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/1d5b56ecb0d815fbfe02ef4c25220ae23083c236
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/default.nix | 48 +++++---------
 pkgs/applications/radio/gnuradio/wrapper.nix | 66 +++++++-------------
 2 files changed, 39 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 785958b63234..bb4170aa2e9f 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -167,12 +167,10 @@ let
       cmakeEnableFlag = "GR_DTV";
     };
     gr-audio = {
-      runtime =
-        [ ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [
-          alsa-lib
-          libjack2
-        ];
+      runtime = lib.optionals stdenv.hostPlatform.isLinux [
+        alsa-lib
+        libjack2
+      ];
       cmakeEnableFlag = "GR_AUDIO";
     };
     gr-channels = {
@@ -273,8 +271,10 @@ let
       ];
     };
   };
-  hasFeature = feat: (if builtins.hasAttr feat features then features.${feat} else true);
+  hasFeature = feat: features.${feat} or true;
+  enabledFeatures = lib.attrValues (lib.filterAttrs (feat: _: hasFeature feat) featuresInfo);
   cross = stdenv.hostPlatform != stdenv.buildPlatform;
+  libgnuradioRuntime = "$(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})";
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -315,26 +315,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     removeReferencesTo
   ]
-  ++ lib.flatten (
-    lib.mapAttrsToList (
-      feat: info:
-      (lib.optionals (hasFeature feat) (
-        (lib.optionals (builtins.hasAttr "native" info) info.native)
-        ++ (lib.optionals (builtins.hasAttr "pythonNative" info) info.pythonNative)
-      ))
-    ) featuresInfo
-  );
-  buildInputs = lib.flatten (
-    lib.mapAttrsToList (
-      feat: info:
-      (lib.optionals (hasFeature feat) (
-        (lib.optionals (builtins.hasAttr "runtime" info) info.runtime)
-        ++ (lib.optionals (
-          builtins.hasAttr "pythonRuntime" info && hasFeature "python-support"
-        ) info.pythonRuntime)
-      ))
-    ) featuresInfo
-  );
+  ++ lib.concatMap (info: info.native or [ ] ++ info.pythonNative or [ ]) enabledFeatures;
+  buildInputs = lib.concatMap (
+    info: info.runtime or [ ] ++ lib.optionals (hasFeature "python-support") (info.pythonRuntime or [ ])
+  ) enabledFeatures;
   cmakeFlags = [
     # https://pybind11.readthedocs.io/en/stable/changelog.html#version-2-13-0-june-25-2024
     (lib.cmakeBool "CMAKE_CROSSCOMPILING" cross)
@@ -370,7 +354,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Inherit functions and Nix attribute sets
     inherit
       hasFeature
-      features
       featuresInfo
       ;
     versionAttr = {
@@ -393,21 +376,20 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
 
   postInstall =
-    ""
     # Gcc references
-    + lib.optionalString (hasFeature "gnuradio-runtime") ''
-      remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+    lib.optionalString (hasFeature "gnuradio-runtime") ''
+      remove-references-to -t ${stdenv.cc} ${libgnuradioRuntime}
     ''
     # Clang references in InstalledDir
     + lib.optionalString (hasFeature "gnuradio-runtime" && stdenv.hostPlatform.isDarwin) ''
-      remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+      remove-references-to -t ${stdenv.cc.cc} ${libgnuradioRuntime}
     ''
     # This is the only python reference worth removing, if needed.
     + lib.optionalString (!hasFeature "python-support") ''
       remove-references-to -t ${python} $out/lib/cmake/gnuradio/GnuradioConfig.cmake
     ''
     + lib.optionalString (!hasFeature "python-support" && hasFeature "gnuradio-runtime") ''
-      remove-references-to -t ${python} $(readlink -f $out/lib/libgnuradio-runtime${stdenv.hostPlatform.extensions.sharedLibrary})
+      remove-references-to -t ${python} ${libgnuradioRuntime}
       remove-references-to -t ${python.pkgs.pybind11} $out/lib/cmake/gnuradio/gnuradio-runtimeTargets.cmake
     '';
   disallowedReferences = [
diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index 3ebf0430be1f..63d6d7a0112a 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -75,19 +75,25 @@ let
     )
     # Add the extraPackages as python modules as well
     ++ (map unwrapped.python.pkgs.toPythonModule extraPackages)
-    ++ lib.flatten (
+    ++ lib.concatLists (
       lib.mapAttrsToList (
-        feat: info:
-        (lib.optionals (
-          (unwrapped.hasFeature feat) && (builtins.hasAttr "pythonRuntime" info)
-        ) info.pythonRuntime)
+        feat: info: lib.optionals (unwrapped.hasFeature feat) (info.pythonRuntime or [ ])
       ) unwrapped.featuresInfo
     );
-  pythonEnv = unwrapped.python.withPackages (ps: pythonPkgs);
+  pythonEnv = unwrapped.python.withPackages (_: pythonPkgs);
+
+  qtPackages = map lib.getBin (
+    [
+      unwrapped.qt.qtbase
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      unwrapped.qt.qtwayland
+    ]
+  );
 
   pname = unwrapped.pname + "-wrapped";
   inherit (unwrapped) outputs version;
-  makeWrapperArgs = builtins.concatStringsSep " " (
+  makeWrapperArgs = lib.concatStringsSep " " (
     # Emulating wrapGAppsHook3 & wrapQtAppsHook working together
     lib.optionals ((unwrapped.hasFeature "gnuradio-companion") || (unwrapped.hasFeature "gr-qtgui")) [
       "--prefix"
@@ -164,29 +170,11 @@ let
       "--prefix"
       "QT_PLUGIN_PATH"
       ":"
-      "${lib.makeSearchPath unwrapped.qt.qtbase.qtPluginPrefix (
-        map lib.getBin (
-          [
-            unwrapped.qt.qtbase
-          ]
-          ++ lib.optionals stdenv.hostPlatform.isLinux [
-            unwrapped.qt.qtwayland
-          ]
-        )
-      )}"
+      "${lib.makeSearchPath unwrapped.qt.qtbase.qtPluginPrefix qtPackages}"
       "--prefix"
       "QML2_IMPORT_PATH"
       ":"
-      "${lib.makeSearchPath unwrapped.qt.qtbase.qtQmlPrefix (
-        map lib.getBin (
-          [
-            unwrapped.qt.qtbase
-          ]
-          ++ lib.optionals stdenv.hostPlatform.isLinux [
-            unwrapped.qt.qtwayland
-          ]
-        )
-      )}"
+      "${lib.makeSearchPath unwrapped.qt.qtbase.qtQmlPrefix qtPackages}"
     ]
     ++ extraMakeWrapperArgs
   );
@@ -222,22 +210,16 @@ let
           lndir
         ];
         buildCommand = ''
-          ${builtins.concatStringsSep "\n" (
-            map (output: ''
-              mkdir ''$${output}
-              lndir -silent ${unwrapped.${output}} ''$${output}
-            '') outputs
-          )}
+          ${lib.concatMapStringsSep "\n" (output: ''
+            mkdir ''$${output}
+            lndir -silent ${unwrapped.${output}} ''$${output}
+          '') outputs}
           cd $out
-          ${lib.optionalString (extraPackages != [ ]) (
-            builtins.concatStringsSep "\n" (
-              map (pkg: ''
-                if [[ -d ${lib.getBin pkg}/bin/ ]]; then
-                  lndir -silent ${pkg}/bin ./bin
-                fi
-              '') extraPackages
-            )
-          )}
+          ${lib.concatMapStringsSep "\n" (pkg: ''
+            if [[ -d ${lib.getBin pkg}/bin/ ]]; then
+              lndir -silent ${lib.getBin pkg}/bin ./bin
+            fi
+          '') extraPackages}
           for i in $out/bin/*; do
             if [[ ! -x "$i" ]]; then
               continue
