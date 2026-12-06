From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlykey: 5.5.0 -> 6.0.0
Date: Sun, 06 Dec 2026 20:10:40 +0000
Message-ID: <598437.patch.0b1fe5f9f878@nixpkgs.nixlore.dev>
In-Reply-To: <598437@nixpkgs.nixlore.dev>
References: <598437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598437/commits/0b1fe5f9f878775308aca7b87a15b58e0c69cfa3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 53aa7dae0d34686ef079d901f1fe96b9d90d825e)
---
 pkgs/by-name/on/onlykey/package.nix | 121 ++++++++++++++--------------
 1 file changed, 61 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/on/onlykey/package.nix b/pkgs/by-name/on/onlykey/package.nix
index 98220dd8dd2d..617b2daa29e6 100644
--- a/pkgs/by-name/on/onlykey/package.nix
+++ b/pkgs/by-name/on/onlykey/package.nix
@@ -1,7 +1,7 @@
 {
   buildNpmPackage,
   fetchFromGitHub,
-  fetchpatch2,
+  jq,
   lib,
   makeDesktopItem,
   nix-update-script,
@@ -10,22 +10,37 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "onlykey";
-  version = "5.5.0";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "trustcrypto";
     repo = "OnlyKey-App";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8MSdr+ghCBPeGp63Yi1T+gyEwXOEUW3vqi9CrCmozrw=";
+    hash = "sha256-VDavGZ4abY00BALcYirTQQTkGgZ4A6j89Pmn9Wahn7I=";
   };
 
-  patches = [
-    # Provides package-lock.json
-    (fetchpatch2 {
-      url = "https://github.com/trustcrypto/OnlyKey-App/commit/b8918cec80f5feda50c24a0aec3d6fb914ea8481.patch";
-      hash = "sha256-ULMZI7fo5SJGrfCRqZzZVoGOTDQ8q/NG/uXMjNkQ+qk=";
-    })
-  ];
+  npmDepsHash = "sha256-jOyolgwz+yCjvQ1uCiZC6oRbsoqQXzxKbJLgl3Un87s=";
+
+  # when installing packages, nw tries to download nwjs in its postInstall
+  # script. The native toolchain (esbuild, rollup, tailwind oxide) ships
+  # prebuilt binaries as optional dependencies, so nothing else needs scripts.
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [ jq ];
+
+  # The app updater fetches upstream's .deb, which is useless for a Nix
+  # install; default the app update check to off (it can still be enabled
+  # in the settings). Firmware update checks are left untouched.
+  postPatch = ''
+    substituteInPlace src/desktop/userPreferences.ts \
+      --replace-fail "  autoUpdate: true," "  autoUpdate: false,"
+    substituteInPlace userPreferences.cjs \
+      --replace-fail \
+        "function defaultForKey(_key) {
+      return true;" \
+        "function defaultForKey(_key) {
+      return _key !== 'autoUpdate';"
+  '';
 
   desktopItem = makeDesktopItem {
     name = "onlykey";
@@ -33,64 +48,49 @@ buildNpmPackage (finalAttrs: {
     icon = "onlykey";
     desktopName = "OnlyKey";
     comment = finalAttrs.meta.description;
-    categories = [
-      "Utility"
-    ];
+    categories = [ "Utility" ];
+    startupWMClass = "OnlyKey";
     terminal = false;
   };
 
-  npmDepsHash = "sha256-DpjB95KEHfAc4GBxY40uUjlN7ifBMUncufVTmTXqDo8=";
-
-  # when installing packages, nw tries to download nwjs in its postInstall
-  # script. There are currently no other postInstall scripts, so this
-  # should not break other things.
-  npmFlags = [ "--ignore-scripts" ];
-
-  postPatch = ''
-    # NW.js 0.102 in Chrome-packaged-app mode never advances
-    # document.readyState past "loading", so DOMContentLoaded and load
-    # events never fire and the wizard UI never initializes (the window
-    # only shows the page background and the "Last message received"
-    # footer text). Dispatch the events manually after the bottom-of-body
-    # scripts have registered their listeners.
-    substituteInPlace app/app.html \
-      --replace-fail \
-        '<script src="/scripts/dialog-links.js"></script>' \
-        '<script src="/scripts/dialog-links.js"></script>
-    <script>setTimeout(() => { document.dispatchEvent(new Event("DOMContentLoaded")); window.dispatchEvent(new Event("load")); }, 0);</script>'
-
-    # The app should not create autostart entries on first launch.
-    substituteInPlace app/app.js \
-      --replace-fail \
-        "} else if (!localStorage.hasOwnProperty('autoLaunch')) {" \
-        "} else if (false && !localStorage.hasOwnProperty('autoLaunch')) {"
-  '';
-
-  postBuild = ''
-    substituteInPlace build/package.json \
-      --replace-fail '"name": "OnlyKey-dev"' '"name": "OnlyKey"' \
-      --replace-fail '"toolbar": true' '"toolbar": false'
-  '';
-
+  # Mirrors buildProductionPackageJson / copyAppPayloadFromRepo in
+  # scripts/release.mjs, which assembles the app.nw payload for releases.
   installPhase = ''
     runHook preInstall
 
-    rm -rf node_modules
-    npm ci --omit=dev --omit=optional --ignore-scripts
-    rm -rf node_modules/nw
-    rm -f node_modules/.bin/nw
-
-    mkdir -p "$out/share"
-    cp -r build "$out/share/onlykey"
-    cp -r node_modules "$out/share/onlykey/node_modules"
-
+    app="$out/share/onlykey"
+    mkdir -p "$app/resources"
+    cp -r dist icon.png userPreferences.cjs desktopBg.cjs desktopInject.js loginAutostart.cjs "$app/"
+    cp resources/ok-tray-logo.png "$app/resources/"
+
+    # Vite bundles everything except the modules the app require()s at
+    # runtime; ship only those, using upstream's own closure computation.
+    node --input-type=module -e '
+      import fs from "node:fs";
+      import { runtimeDependencyClosure, verifyStagedRuntimeDeps } from "./scripts/release.mjs";
+      const app = process.argv[1];
+      const lock = JSON.parse(fs.readFileSync("package-lock.json", "utf8"));
+      for (const key of runtimeDependencyClosure(lock)) {
+        fs.cpSync(key, `''${app}/''${key}`, { recursive: true });
+      }
+      verifyStagedRuntimeDeps(app);
+    ' "$app"
+    rm -rf "$app"/node_modules/*/bin
+
+    jq '{
+      name, productName, version, version_name, description,
+      main: "dist/index.html",
+      "chromium-args": .["chromium-args"],
+      window: (.window + { toolbar: false })
+    }' package.json > "$app/package.json"
+
+    install -Dm644 resources/onlykey_logo_128.png "$out/share/icons/hicolor/128x128/apps/onlykey.png"
+    install -Dm644 resources/onlykey_logo_48.png "$out/share/icons/hicolor/48x48/apps/onlykey.png"
+    install -Dm644 resources/onlykey_logo_16.png "$out/share/icons/hicolor/16x16/apps/onlykey.png"
     ln -s "${finalAttrs.desktopItem}/share/applications" "$out/share/applications"
 
-    mkdir -p "$out/share/icons/hicolor/128x128/apps"
-    install -D resources/onlykey_logo_128.png "$out/share/icons/hicolor/128x128/apps/onlykey.png"
-
-    makeWrapper ${nwjs}/bin/nw "$out/bin/onlykey" \
-      --add-flags "$out/share/onlykey"
+    makeWrapper ${lib.getExe' nwjs "nw"} "$out/bin/onlykey" \
+      --add-flags "$app"
 
     runHook postInstall
   '';
@@ -105,5 +105,6 @@ buildNpmPackage (finalAttrs: {
     changelog = "https://github.com/trustcrypto/OnlyKey-App/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "onlykey";
+    inherit (nwjs.meta) platforms;
   };
 })
