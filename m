From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] repath-studio: add python to runtime closure
Date: Fri, 31 Jul 2026 08:34:24 +0000
Message-ID: <547682.patch.38f9ff9abeb3@nixpkgs.nixlore.dev>
In-Reply-To: <547682@nixpkgs.nixlore.dev>
References: <547682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547682/commits/38f9ff9abeb32d8530cc2e565968ba61f89a435f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit ab074c3a328353c971a6c7685570b0e3db516b0d)
---
 pkgs/by-name/re/repath-studio/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index 262f81652484..5f62e0f037b1 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -12,6 +12,7 @@
   clojure,
   git,
   vips,
+  python3,
 
   writeShellScriptBin,
   copyDesktopItems,
@@ -67,6 +68,10 @@ buildNpmPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace shadow-cljs.edn \
       --replace-fail ":shadow-git-inject/version" '"v${finalAttrs.version}"'
+
+    substituteInPlace src/renderer/shell/impl/python.cljs \
+      --replace-fail '"/pyodide/pyodide.js"' '"pyodide/pyodide.js"' \
+      --replace-fail '(js/loadPyodide)' '(js/loadPyodide #js {:indexURL "pyodide/"})'
   '';
 
   buildPhase = ''
@@ -90,6 +95,7 @@ buildNpmPackage (finalAttrs: {
     runHook postBuild
   '';
 
+  # NOTE: use "--set-default ELECTRON_ENABLE_LOGGING 1" to debug
   installPhase = ''
     runHook preInstall
 
@@ -99,7 +105,8 @@ buildNpmPackage (finalAttrs: {
         ''
           mkdir -p $out/Applications
           cp -r "dist/mac"*"/Repath Studio.app" "$out/Applications"
-          makeWrapper "$out/Applications/Repath Studio.app/Contents/MacOS/Repath Studio" "$out/bin/repath-studio"
+          makeWrapper "$out/Applications/Repath Studio.app/Contents/MacOS/Repath Studio" "$out/bin/repath-studio" \
+            --prefix PATH : ${lib.makeBinPath [ python3 ]} \
         ''
       else
         # bash
@@ -112,6 +119,7 @@ buildNpmPackage (finalAttrs: {
             --add-flags "$out/share/repath-studio/app.asar" \
             --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
             --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+            --prefix PATH : ${lib.makeBinPath [ python3 ]} \
             --inherit-argv0
         ''
     }
