From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] repath-studio: 0.4.26 -> 0.4.27
Date: Wed, 28 Oct 2026 10:08:38 +0000
Message-ID: <579994.patch.ff1e93b29135@nixpkgs.nixlore.dev>
In-Reply-To: <579994@nixpkgs.nixlore.dev>
References: <579994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579994/commits/ff1e93b29135216fef3ae000abe2847e82d6d79d
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/repath-studio/repath-studio/compare/v0.4.26...v0.4.27
Changelog: https://github.com/repath-studio/repath-studio/releases/tag/v0.4.27

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit c5aae3e0712470063c0ac70585e31ac7d4777ca8)
---
 .../0001-disable-auto-update-check.patch      | 39 ++++++++++++-------
 .../re/repath-studio/fix-karma-sandbox.patch  | 17 ++++++--
 pkgs/by-name/re/repath-studio/package.nix     | 20 +++++++---
 3 files changed, 54 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch b/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch
index da68ae26f1e6..c7bc92992209 100644
--- a/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch
+++ b/pkgs/by-name/re/repath-studio/0001-disable-auto-update-check.patch
@@ -5,11 +5,11 @@ Subject: [PATCH] disable auto update check
 
 Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
 ---
- src/electron/main.cljs | 5 +----
- 1 file changed, 1 insertion(+), 4 deletions(-)
+ src/electron/main.cljs | 10 ----------
+ 1 file changed, 10 deletions(-)
 
 diff --git a/src/electron/main.cljs b/src/electron/main.cljs
-index 4075cbb..561239c 100644
+index 716dc5a..7383798 100644
 --- a/src/electron/main.cljs
 +++ b/src/electron/main.cljs
 @@ -5,7 +5,6 @@
@@ -20,17 +20,30 @@ index 4075cbb..561239c 100644
     ["os" :as os]
     ["path" :as path]
     ["url" :as url]
-@@ -164,9 +163,7 @@
-   (register-web-contents-events)
-   (register-ipc-on-events)
-   (register-ipc-handle-events)
--  (register-window-events)
+@@ -64,14 +63,6 @@
+   (.close ^js @loading-window)
+   (.initialize log)
+ 
+-  (set! (.-autoDownload autoUpdater) false)
+-
+-  (.on autoUpdater "update-available"
+-       (fn [^js info]
+-         (send-to-renderer "update-available" (.-version info))))
 -
--  (.checkForUpdatesAndNotify autoUpdater))
-+  (register-window-events))
+-  (.checkForUpdatesAndNotify autoUpdater)
+-
+   (send-to-renderer (if (.isMaximized ^js @main-window)
+                       "maximized"
+                       "unmaximized"))
+@@ -104,8 +95,7 @@
+      ["save-document" file/save]
+      ["save-document-as" file/save-as]
+      ["print" file/show-print-dialog]
+-     ["open-documents-from-args" #(open-arg-document (.-argv js/process))]
+-     ["apply-update" #(.downloadUpdate autoUpdater)]]]
++     ["open-documents-from-args" #(open-arg-document (.-argv js/process))]]]
+     (.handle ipcMain e #(f %2))))
  
- (defn init-loading-window! []
-   (reset! loading-window
+ (defn register-window-events []
 -- 
 2.55.0
-
diff --git a/pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch b/pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch
index 45c3a8dfe8e2..b258b4630636 100644
--- a/pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch
+++ b/pkgs/by-name/re/repath-studio/fix-karma-sandbox.patch
@@ -1,7 +1,7 @@
 --- a/karma.conf.js
 +++ b/karma.conf.js
-@@ -2,13 +2,14 @@
-   var junitOutputDir = process.env.CIRCLE_TEST_REPORTS || "target/junit"
+@@ -3,19 +3,24 @@ module.exports = function (config) {
+   var junitOutputDir = 'junit'
  
    config.set({
 -    browserDisconnectTimeout: 10000,
@@ -17,7 +17,18 @@
          ]
        },
        CustomElectron: {
-@@ -44,6 +45,9 @@
+         base: 'Electron',
+         require: __dirname + '/test/electron/test-main.js',
+-        flags: ['--no-sandbox'],
++        flags: [
++          '--no-sandbox',
++          '--disable-gpu',
++          '--disable-dev-shm-usage'
++        ],
+         browserWindowOptions: {
+           webPreferences: {
+             preload: __dirname + '/resources/preload.js',
+@@ -46,6 +51,9 @@ module.exports = function (config) {
        outputDir: junitOutputDir + '/karma', // results will be saved as outputDir/browserName.xml
        outputFile: undefined, // if included, results will be saved as outputDir/browserName/outputFile
        suite: '' // suite will become the package name attribute in xml testsuite element
diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index e4254646102f..59abdbe8ed99 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -14,8 +14,10 @@
   git,
   vips,
   python3,
+  xvfb-run,
 
   writeShellScriptBin,
+  writableTmpDirAsHomeHook,
   copyDesktopItems,
   makeDesktopItem,
   makeWrapper,
@@ -58,13 +60,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
-  version = "0.4.26";
+  version = "0.4.27";
 
   src = fetchFromGitHub {
     owner = "repath-studio";
     repo = "repath-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aLHQhhIF/GQYVO5p0Wlr8VGt71NOohRnu78tJhGvyp8=";
+    hash = "sha256-Jjx5vz7k6koSftw3oPHHAWVjwz+wZ1Jdc3cLZcmbjHI=";
   };
 
   patches = [
@@ -80,7 +82,7 @@ buildNpmPackage (finalAttrs: {
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-8fZjwwZuuiXYTq9NUkvcVaj+mewGfK2vaiq6z7rHoTo=";
+  npmDepsHash = "sha256-l43osku0AiJo1s8x4ze/SFO1L2G/rN0Iw4A+tv7+zc4=";
 
   nativeBuildInputs = [
     finalAttrs.passthru.clojureWithHome
@@ -121,6 +123,7 @@ buildNpmPackage (finalAttrs: {
     chmod -R u+w "$electron_dist"
 
     npm run build
+    rm -rf .shadow-cljs .cpcache android ios
     ${lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p build
       png2icns build/icon.icns resources/public/img/icon.png
@@ -151,7 +154,7 @@ buildNpmPackage (finalAttrs: {
         # bash
         ''
           mkdir -p $out/share/{repath-studio,icons/hicolor/scalable/apps}
-          cp -r dist/*-unpacked/resources/app.asar $out/share/repath-studio
+          cp -r dist/*-unpacked/resources/app.asar* $out/share/repath-studio/
           cp resources/public/img/icon.svg $out/share/icons/hicolor/scalable/apps/repath-studio.svg
 
           makeWrapper '${lib.getExe electron}' "$out/bin/repath-studio" \
@@ -166,9 +169,14 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeCheckInputs = lib.optionals finalAttrs.doCheck [
+    writableTmpDirAsHomeHook
+    xvfb-run
+  ];
+
   # chromium package not available for darwin
   doCheck = stdenv.hostPlatform.isLinux;
-  checkPhase = lib.optionalString (stdenv.hostPlatform.isLinux) /* sh */ ''
+  checkPhase = lib.optionalString finalAttrs.doCheck /* sh */ ''
     runHook preCheck
     export ELECTRON_OVERRIDE_DIST_PATH="$electron_dist"
     export PUPPETEER_EXECUTABLE_PATH=${chromium}/bin/chromium
@@ -251,7 +259,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-7J1sK7fg/gBLln4KTt9q65Vt0FjCjR81vGRwhwSdw4o=";
+      outputHash = "sha256-Q9O7vZtpxL/JaV2gVNdmZJg3X4uJoUNFdrnDCZF/KUs=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
