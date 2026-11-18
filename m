From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] logseq-og: 1.0.0 -> 1.0.0-unstable-2026-05-28, actually use new name
Date: Wed, 18 Nov 2026 17:12:48 +0000
Message-ID: <590003.patch.ab30613d890d@nixpkgs.nixlore.dev>
In-Reply-To: <590003@nixpkgs.nixlore.dev>
References: <590003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590003/commits/ab30613d890dc2662c3f326ad32615c5ecc73628
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lo/logseq-og/bump-better-sqlite3.patch    | 129 ------------------
 pkgs/by-name/lo/logseq-og/bump-yauzl.patch    |   4 +-
 pkgs/by-name/lo/logseq-og/package.nix         |  63 +++++----
 3 files changed, 33 insertions(+), 163 deletions(-)
 delete mode 100644 pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch

diff --git a/pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch b/pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch
deleted file mode 100644
index 782e3c3ff214..000000000000
--- a/pkgs/by-name/lo/logseq-og/bump-better-sqlite3.patch
+++ /dev/null
@@ -1,129 +0,0 @@
-diff --git a/resources/package.json b/resources/package.json
-index de39ccc..d42b7fb 100644
---- a/resources/package.json
-+++ b/resources/package.json
-@@ -25,7 +25,7 @@
-     "@logseq/rsapi": "0.0.92",
-     "@sentry/electron": "2.5.1",
-     "abort-controller": "3.0.0",
--    "better-sqlite3": "12.4.1",
-+    "better-sqlite3": "12.8.0",
-     "chokidar": "^3.5.1",
-     "command-exists": "1.2.9",
-     "diff-match-patch": "1.0.5",
-diff --git a/static/yarn.lock b/static/yarn.lock
-index 36b4476..4738ef9 100644
---- a/static/yarn.lock
-+++ b/static/yarn.lock
-@@ -1444,11 +1444,6 @@ ansi-regex@^5.0.1:
-   resolved "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-5.0.1.tgz#082cb2c89c9fe8659a311a53bd6a4dc5301db304"
-   integrity sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ==
- 
--ansi-regex@^6.0.1:
--  version "6.2.2"
--  resolved "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-6.2.2.tgz#60216eea464d864597ce2832000738a0589650c1"
--  integrity sha512-Bq3SmSpyFHaWjPk8If9yc6svM8c56dB5BAtW4Qbw5jHTwwXXcTLoRMkpDJp6VL0XzlWaCHTXrkFURMYmD0sLqg==
--
- ansi-styles@^4.0.0, ansi-styles@^4.1.0:
-   version "4.3.0"
-   resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-4.3.0.tgz#edd803628ae71c04c85ae7a0906edad34b648937"
-@@ -1461,11 +1456,6 @@ ansi-styles@^6.0.0:
-   resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-6.2.1.tgz#0e62320cf99c21afff3b3012192546aacbfb05c5"
-   integrity sha512-bN798gFfQX+viw3R7yrGWRqnrN2oRkEkUjjl4JNn4E8GxxbjtG3FbrEIIY3l8/hrwUwIeCZvi4QuOTP4MErVug==
- 
--ansi-styles@^6.2.1:
--  version "6.2.3"
--  resolved "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-6.2.3.tgz#c044d5dcc521a076413472597a1acb1f103c4041"
--  integrity sha512-4Dj6M28JB+oAH8kFkTLUo+a2jwOFkuqb3yucU0CANcRRUbxS0cP0nZYCGjcc3BNXwRIsUVmDGgzawme7zvJHvg==
--
- anymatch@~3.1.2:
-   version "3.1.3"
-   resolved "https://registry.yarnpkg.com/anymatch/-/anymatch-3.1.3.tgz#790c58b19ba1720a84205b57c618d5ad8524973e"
-@@ -1653,10 +1643,10 @@ baseline-browser-mapping@^2.8.25:
-   resolved "https://registry.yarnpkg.com/baseline-browser-mapping/-/baseline-browser-mapping-2.8.28.tgz#9ef511f5a7c19d74a94cafcbf951608398e9bdb3"
-   integrity sha512-gYjt7OIqdM0PcttNYP2aVrr2G0bMALkBaoehD4BuRGjAOtipg0b6wHg1yNL+s5zSnLZZrGHOw4IrND8CD+3oIQ==
- 
--better-sqlite3@12.4.1:
--  version "12.4.1"
--  resolved "https://registry.yarnpkg.com/better-sqlite3/-/better-sqlite3-12.4.1.tgz#f78df6c80530d1a0b750b538033e6199b7d30d26"
--  integrity sha512-3yVdyZhklTiNrtg+4WqHpJpFDd+WHTg2oM7UcR80GqL05AOV0xEJzc6qNvFYoEtE+hRp1n9MpN6/+4yhlGkDXQ==
-+better-sqlite3@12.8.0:
-+  version "12.8.0"
-+  resolved "https://registry.yarnpkg.com/better-sqlite3/-/better-sqlite3-12.8.0.tgz#ec9ccd4a426a35f3b9355c147af6c92a6ddd6862"
-+  integrity sha512-RxD2Vd96sQDjQr20kdP+F+dK/1OUNiVOl200vKBZY8u0vTwysfolF6Hq+3ZK2+h8My9YvZhHsF+RSGZW2VYrPQ==
-   dependencies:
-     bindings "^1.5.0"
-     prebuild-install "^7.1.1"
-@@ -3081,11 +3071,6 @@ get-caller-file@^2.0.5:
-   resolved "https://registry.yarnpkg.com/get-caller-file/-/get-caller-file-2.0.5.tgz#4f94412a82db32f36e3b0b9741f8a97feb031f7e"
-   integrity sha512-DyFP3BM/3YHTQOCUL/w0OZHR0lpKeGrxotcHWcqNEdnltqFwXVfhEBQ94eIo34AfQpo0rGki4cyIiftY06h2Fg==
- 
--get-east-asian-width@^1.3.0:
--  version "1.4.0"
--  resolved "https://registry.yarnpkg.com/get-east-asian-width/-/get-east-asian-width-1.4.0.tgz#9bc4caa131702b4b61729cb7e42735bc550c9ee6"
--  integrity sha512-QZjmEOC+IT1uk6Rx0sX22V6uHWVwbdbxf1faPqJ1QhLdGgsRGCZoyaQBm/piRdJy/D2um6hM1UP7ZEeQ4EkP+Q==
--
- get-folder-size@^2.0.1:
-   version "2.0.1"
-   resolved "https://registry.yarnpkg.com/get-folder-size/-/get-folder-size-2.0.1.tgz#3fe0524dd3bad05257ef1311331417bcd020a497"
-@@ -5201,13 +5186,14 @@ stream-buffers@~2.2.0:
-     is-fullwidth-code-point "^3.0.0"
-     strip-ansi "^6.0.1"
- 
--string-width@8.1.0, string-width@^4.1.0, string-width@^4.2.0, string-width@^4.2.3, string-width@^5.0.0, string-width@^5.1.2, string-width@^7.0.0:
--  version "8.1.0"
--  resolved "https://registry.yarnpkg.com/string-width/-/string-width-8.1.0.tgz#9e9fb305174947cf45c30529414b5da916e9e8d1"
--  integrity sha512-Kxl3KJGb/gxkaUMOjRsQ8IrXiGW75O4E3RPjFIINOVH8AMl2SQ/yWdTzWwF3FevIX9LcMAjJW+GRwAlAbTSXdg==
-+string-width@4.2.0, string-width@^4.1.0, string-width@^4.2.0, string-width@^4.2.3, string-width@^5.0.0, string-width@^5.1.2:
-+  version "4.2.0"
-+  resolved "https://registry.yarnpkg.com/string-width/-/string-width-4.2.0.tgz#952182c46cc7b2c313d1596e623992bd163b72b5"
-+  integrity sha512-zUz5JD+tgqtuDjMhwIg5uFVV3dtqZ9yQJlZVfq4I01/K5Paj5UHj7VyrQOJvzawSVlKpObApbfD0Ed6yJc+1eg==
-   dependencies:
--    get-east-asian-width "^1.3.0"
--    strip-ansi "^7.1.0"
-+    emoji-regex "^8.0.0"
-+    is-fullwidth-code-point "^3.0.0"
-+    strip-ansi "^6.0.0"
- 
- string_decoder@^1.1.1:
-   version "1.3.0"
-@@ -5223,12 +5209,12 @@ string_decoder@^1.1.1:
-   dependencies:
-     ansi-regex "^5.0.1"
- 
--strip-ansi@7.1.2, strip-ansi@^6.0.0, strip-ansi@^6.0.1, strip-ansi@^7.0.1, strip-ansi@^7.1.0:
--  version "7.1.2"
--  resolved "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-7.1.2.tgz#132875abde678c7ea8d691533f2e7e22bb744dba"
--  integrity sha512-gmBGslpoQJtgnMAvOVqGZpEz9dyoKTCzy2nfz/n8aIFhN/jCE/rCmcxabB6jOOHV+0WNnylOxaxBQPSvcWklhA==
-+strip-ansi@^6.0.0, strip-ansi@^6.0.1, strip-ansi@^7.0.1:
-+  version "6.0.1"
-+  resolved "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-6.0.1.tgz#9e26c63d30f53443e9489495b2105d37b67a85d9"
-+  integrity sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==
-   dependencies:
--    ansi-regex "^6.0.1"
-+    ansi-regex "^5.0.1"
- 
- strip-bom@^3.0.0:
-   version "3.0.0"
-@@ -5710,14 +5696,14 @@ word-wrap@^1.2.3:
-     string-width "^4.1.0"
-     strip-ansi "^6.0.0"
- 
--wrap-ansi@9.0.2, wrap-ansi@^6.2.0, wrap-ansi@^7.0.0, wrap-ansi@^8.0.1, wrap-ansi@^8.1.0:
--  version "9.0.2"
--  resolved "https://registry.yarnpkg.com/wrap-ansi/-/wrap-ansi-9.0.2.tgz#956832dea9494306e6d209eb871643bb873d7c98"
--  integrity sha512-42AtmgqjV+X1VpdOfyTGOYRi0/zsoLqtXQckTmqTeybT+BDIbM/Guxo7x3pE2vtpr1ok6xRqM9OpBe+Jyoqyww==
-+wrap-ansi@^6.2.0, wrap-ansi@^7.0.0, wrap-ansi@^8.0.1, wrap-ansi@^8.1.0:
-+  version "7.0.0"
-+  resolved "https://registry.yarnpkg.com/wrap-ansi/-/wrap-ansi-7.0.0.tgz#67e145cff510a6a6984bdf1152911d69d2eb9e43"
-+  integrity sha512-YVGIj2kamLSTxw6NsZjoBxfSwsn0ycdesmc4p+Q21c5zPuZ1pl+NfxVdxPtdHvmNVOQ6XSYG4AUtyt/Fi7D16Q==
-   dependencies:
--    ansi-styles "^6.2.1"
--    string-width "^7.0.0"
--    strip-ansi "^7.1.0"
-+    ansi-styles "^4.0.0"
-+    string-width "^4.1.0"
-+    strip-ansi "^6.0.0"
- 
- wrappy@1:
-   version "1.0.2"
diff --git a/pkgs/by-name/lo/logseq-og/bump-yauzl.patch b/pkgs/by-name/lo/logseq-og/bump-yauzl.patch
index bbb5118dc3e6..842de7c67125 100644
--- a/pkgs/by-name/lo/logseq-og/bump-yauzl.patch
+++ b/pkgs/by-name/lo/logseq-og/bump-yauzl.patch
@@ -7,8 +7,8 @@ index d42b7fb..6e66826 100644
    },
    "resolutions": {
 +    "yauzl": "^3.3.1",
-     "**/electron": "38.4.0",
-     "**/node-abi": "4.14.0",
+     "**/electron": "41.7.1",
+     "**/node-abi": "4.31.0",
      "**/node-gyp": "12.0.0",
 diff --git a/static/yarn.lock b/static/yarn.lock
 index 4738ef9..413dcd9 100644
diff --git a/pkgs/by-name/lo/logseq-og/package.nix b/pkgs/by-name/lo/logseq-og/package.nix
index 9b674214e3b8..c5362e526614 100644
--- a/pkgs/by-name/lo/logseq-og/package.nix
+++ b/pkgs/by-name/lo/logseq-og/package.nix
@@ -26,17 +26,20 @@
 }:
 
 let
+  # upstream bumped the electron version in the used unstable revision to electron_41
+  # however, plugin loading was not actually fixed
+  # See: https://github.com/logseq/og/issues/32
   electron = electron_39;
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "logseq";
-  version = "1.0.0";
+  pname = "logseq-og";
+  version = "1.0.0-unstable-2026-05-28";
 
   src = fetchFromGitHub {
     owner = "logseq";
     repo = "og";
-    tag = finalAttrs.version;
-    hash = "sha256-4IvtEmgELTxc0AyzGK3xomYP//wAnwP4vtsJkZ36WbI=";
+    rev = "6e7afa8eb040686ff057156ee877193b581dd369";
+    hash = "sha256-LJuZDyfGQW28ARn9RTqQ1bRI1htfoqt8zhb6UuJLek0=";
   };
 
   patches = [
@@ -58,16 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./electron-forge-package-instead-of-make.patch
     ./electron-forge-disable-signing.patch
 
-    # bumps better-sqlite3 to work with electron 39+
-    # also fixes outdated yarn.lock
-    ./bump-better-sqlite3.patch
-
     # zip extraction fails on newer nodejs versions without this fix
     ./bump-yauzl.patch
   ];
 
   mavenRepo = stdenv.mkDerivation {
-    name = "logseq-${finalAttrs.version}-maven-deps";
+    name = "logseq-og-${finalAttrs.version}-maven-deps";
     inherit (finalAttrs) src patches;
 
     nativeBuildInputs = [ clojure ];
@@ -107,29 +106,29 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   yarnOfflineCacheRoot = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-root";
+    name = "logseq-og-${finalAttrs.version}-yarn-deps-root";
     inherit (finalAttrs) src patches;
-    hash = "sha256-xfAJ38shd92KdRfh/P7BH4eolZHQmzl4raoH1aZpGRk=";
+    hash = "sha256-dYzozo2wo4lZRi3R7S/f5yqVlLlF/TmrwkD4/xsGQAE=";
   };
 
   # ./static and ./resources are combined into ./static by the build process
   # ./static contains the lockfile and ./resources contains everything else
   yarnOfflineCacheStaticResources = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-static-resources";
+    name = "logseq-og-${finalAttrs.version}-yarn-deps-static-resources";
     inherit (finalAttrs) src patches;
     postPatch = "cd ./static";
-    hash = "sha256-TFisR5GwcKmuddGhe0i6rAmr2wDWzed/mXnxVGARYK0=";
+    hash = "sha256-aqQwKwRxR8OPI/EnKVy9HgpuQx5MQGvXwoTCyWwrB7U=";
   };
 
   yarnOfflineCacheAmplify = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-amplify";
+    name = "logseq-og-${finalAttrs.version}-yarn-deps-amplify";
     inherit (finalAttrs) src patches;
     postPatch = "cd ./packages/amplify";
     hash = "sha256-IOhSwIf5goXCBDGHCqnsvWLf3EUPqq75xfQg55snIp4=";
   };
 
   yarnOfflineCacheTldraw = fetchYarnDeps {
-    name = "logseq-${finalAttrs.version}-yarn-deps-tldraw";
+    name = "logseq-og-${finalAttrs.version}-yarn-deps-tldraw";
     inherit (finalAttrs) src patches;
     postPatch = "cd ./tldraw";
     hash = "sha256-CtMl3MPlyO5nWfFhCC1SLb/+1HUM3YfFATAPqJg3rUo=";
@@ -257,25 +256,25 @@ stdenv.mkDerivation (finalAttrs: {
     find static/out/*/resources/app/node_modules -type f -executable -exec remove-references-to -t ${nodejs-slim} '{}' \;
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 static/icons/logseq.png "$out/share/icons/hicolor/512x512/apps/logseq.png"
+    install -Dm644 static/icons/logseq.png "$out/share/icons/hicolor/512x512/apps/logseq-og.png"
 
-    mkdir -p $out/share/logseq
-    cp -r static/out/*/{locales,resources{,.pak}} $out/share/logseq
+    mkdir -p "$out/share/logseq-og"
+    cp -r static/out/*/{locales,resources{,.pak}} "$out/share/logseq-og"
 
-    makeWrapper ${lib.getExe electron} $out/bin/logseq \
-        --add-flags $out/share/logseq/resources/app \
+    makeWrapper ${lib.getExe electron} "$out/bin/logseq-og" \
+        --add-flags "$out/share/logseq-og/resources/app" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
         --set-default LOCAL_GIT_DIRECTORY ${git} \
         --inherit-argv0
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r static/out/*/Logseq.app $out/Applications
+    mkdir -p "$out/Applications"
+    cp -r static/out/*/Logseq-OG.app "$out/Applications"
 
-    wrapProgram $out/Applications/Logseq.app/Contents/MacOS/Logseq \
+    wrapProgram "$out/Applications/Logseq-OG.app/Contents/MacOS/Logseq-OG" \
       --set-default LOCAL_GIT_DIRECTORY ${git}
 
-    makeWrapper $out/Applications/Logseq.app/Contents/MacOS/Logseq $out/bin/logseq
+    makeWrapper "$out/Applications/Logseq-OG.app/Contents/MacOS/Logseq-OG" "$out/bin/logseq-og"
   ''
   + ''
     runHook postInstall
@@ -283,24 +282,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "Logseq";
-      desktopName = "Logseq";
-      exec = "logseq %U";
+      name = "Logseq-OG";
+      desktopName = "Logseq OG";
+      exec = "logseq-og %U";
       terminal = false;
-      icon = "logseq";
-      startupWMClass = "Logseq";
+      icon = "logseq-og";
+      startupWMClass = "Logseq OG";
       comment = "A privacy-first, open-source platform for knowledge management and collaboration.";
-      mimeTypes = [ "x-scheme-handler/logseq" ];
+      mimeTypes = [ "x-scheme-handler/logseq-og" ];
       categories = [ "Utility" ];
     })
   ];
 
   meta = {
     description = "Privacy-first, open-source platform for knowledge management and collaboration";
-    homepage = "https://github.com/logseq/logseq";
+    homepage = "https://github.com/logseq/og";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ tomasajt ];
-    mainProgram = "logseq";
+    mainProgram = "logseq-og";
     platforms = electron.meta.platforms;
   };
 })
