From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marktext: 0.17.0-unstable-2025-11-19 -> 0.19.1
Date: Sat, 08 Aug 2026 21:13:28 +0000
Message-ID: <550608.patch.c5494648d9a8@nixpkgs.nixlore.dev>
In-Reply-To: <550608@nixpkgs.nixlore.dev>
References: <550608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550608/commits/c5494648d9a81569aeb4b24d8965a819a89a9742
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix pnpm/electron-builder packaging
---
 .../ma/marktext/0001-update-electron.patch    |  45 -----
 pkgs/by-name/ma/marktext/package.nix          | 170 +++++++-----------
 2 files changed, 67 insertions(+), 148 deletions(-)
 delete mode 100644 pkgs/by-name/ma/marktext/0001-update-electron.patch

diff --git a/pkgs/by-name/ma/marktext/0001-update-electron.patch b/pkgs/by-name/ma/marktext/0001-update-electron.patch
deleted file mode 100644
index 1b769546ca42..000000000000
--- a/pkgs/by-name/ma/marktext/0001-update-electron.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From d9ee8be58200be1bcf1cf16dda44de811a9e4660 Mon Sep 17 00:00:00 2001
-From: wxt <3264117476@qq.com>
-Date: Fri, 8 Nov 2024 09:06:22 +0800
-Subject: [PATCH] update electron
-
----
- package.json | 2 +-
- yarn.lock    | 8 ++++----
- 2 files changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/package.json b/package.json
-index 3b8e07a8..b4956d9d 100644
---- a/package.json
-+++ b/package.json
-@@ -34,7 +34,7 @@
-     "deobfuscateStackTrace": "node tools/deobfuscateStackTrace.js"
-   },
-   "dependencies": {
--    "@electron/remote": "^2.0.8",
-+    "@electron/remote": "^2.1.2",
-     "@hfelix/electron-localshortcut": "^4.0.1",
-     "@marktext/file-icons": "^1.0.6",
-     "@octokit/rest": "^18.12.0",
-diff --git a/yarn.lock b/yarn.lock
-index 4abf622d..d2310b45 100644
---- a/yarn.lock
-+++ b/yarn.lock
-@@ -1589,10 +1589,10 @@
-     global-agent "^3.0.0"
-     global-tunnel-ng "^2.7.1"
- 
--"@electron/remote@^2.0.8":
--  version "2.0.8"
--  resolved "https://registry.yarnpkg.com/@electron/remote/-/remote-2.0.8.tgz#85ff321f0490222993207106e2f720273bb1a5c3"
--  integrity sha512-P10v3+iFCIvEPeYzTWWGwwHmqWnjoh8RYnbtZAb3RlQefy4guagzIwcWtfftABIfm6JJTNQf4WPSKWZOpLmHXw==
-+"@electron/remote@^2.1.2":
-+  version "2.1.2"
-+  resolved "https://registry.yarnpkg.com/@electron/remote/-/remote-2.1.2.tgz#52a97c8faa5b769155b649ef262f2f8c851776e6"
-+  integrity sha512-EPwNx+nhdrTBxyCqXt/pftoQg/ybtWDW3DUWHafejvnB1ZGGfMpv6e15D8KeempocjXe78T7WreyGGb3mlZxdA==
- 
- "@electron/universal@1.2.1":
-   version "1.2.1"
--- 
-2.47.0
-
diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index 7afb858ed5ce..38c566cafa79 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -2,11 +2,10 @@
   stdenv,
   fetchFromGitHub,
   lib,
-  fetchYarnDeps,
-  yarn,
-  fixup-yarn-lock,
+  fetchPnpmDeps,
+  pnpm_10,
+  pnpmConfigHook,
   nodejs,
-  electron,
   python3,
   node-gyp,
   libx11,
@@ -14,154 +13,122 @@
   libxkbfile,
   fontconfig,
   node-gyp-build,
-  ripgrep,
   pkg-config,
   libsecret,
-  yarnBuildHook,
-  makeShellWrapper,
-  unstableGitUpdater,
-  xcbuild,
-  libtool,
+  makeWrapper,
+  electron,
+  nix-update-script,
 }:
-
+let
+  pnpm = pnpm_10;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "marktext";
-  version = "0.17.0-unstable-2025-11-19";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "marktext";
     repo = "marktext";
-    rev = "aa71e33e07845419533d767ad0d260a7c267cec7";
-    hash = "sha256-c/MxYGFFCfC5KcvtBYuxSqeZ4WuAq5zPuBfYqXczicU=";
-    postFetch = ''
-      cd $out
-      patch -p1 < ${./0001-update-electron.patch}
-    ''; # Need for offlineCache
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i1CjwRndcDUNpoMUPZ9U2TI/OsSX/WH8zXgEMHy338k=";
   };
 
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-mr79FV/LHkoY3vX9B5yv95IQIJQ9akwfslKndKYmwCo=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit pnpm;
+    inherit (finalAttrs) pname src version;
+
+    fetcherVersion = 4;
+    pnpmInstallFlags = [ "--no-frozen-lockfile" ];
+    hash = "sha256-PNFWviNG77Bfs0R08jCUDVQ/1O/1Q82iLWK+2tYLHg0=";
   };
 
   nativeBuildInputs = [
-    yarn
-    fixup-yarn-lock
-    makeShellWrapper
-    yarnBuildHook
     (python3.withPackages (ps: with ps; [ packaging ]))
-    pkg-config
-    nodejs
+    makeWrapper
     node-gyp
     node-gyp-build
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    xcbuild
-    libtool
+    nodejs
+    pkg-config
+    pnpmConfigHook
   ];
 
   buildInputs = [
+    fontconfig
     libsecret
     libx11
     libxkbfile
-    fontconfig
+    pnpm
     xorgproto
   ];
 
-  postPatch = ''
-    substituteInPlace src/common/filesystem/paths.js \
-      --replace-fail "process.resourcesPath" "'$out/opt/marktext/resources'"
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
-    substituteInPlace src/main/cli/index.js \
-      --replace-fail "process.argv.slice(1)" "process.argv.slice(2)"
+  # Patch i18n.ts before building
+  postPatch = ''
+    # Fix static/locales folder location
+    substituteInPlace packages/desktop/src/common/i18n.ts \
+      --replace-fail \
+        "process.resourcesPath, 'static', 'locales'" \
+        "__dirname, '..', '..', 'static', 'locales'"
   '';
 
-  configurePhase = ''
-    runHook preConfigure
+  buildPhase = ''
+    runHook preBuild
 
-    export HOME=$(mktemp -d)
-    yarn config --offline set yarn-offline-mirror ${finalAttrs.offlineCache}
-    fixup-yarn-lock yarn.lock
-
-    # set nodedir to prevent node-gyp from downloading headers
-    # taken from https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific
-    mkdir -p $HOME/.node-gyp/${nodejs.version}
-    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
+    # Need for electron-rebuild
     export npm_config_nodedir=${nodejs}
 
-    yarn --offline --frozen-lockfile install --ignore-scripts --no-progress --non-interactive
-
-    patchShebangs node_modules
-
-    substituteInPlace node_modules/node-gyp/gyp/pylib/gyp/input.py \
-      --replace-fail "from distutils.version import StrictVersion" "from packaging.version import Version as StrictVersion"
+    # Generate minified locale files
+    pnpm run minify-locales
 
-    ./node_modules/.bin/electron-rebuild -f
+    pnpm run build
 
-    substituteInPlace package.json \
-      --replace-fail "electron-rebuild -f" "echo 0" \
-      --replace-fail "&& yarn run lint:fix" ""
+    # Rebuild native modules
+    pnpm exec electron-rebuild -f --module-dir packages/desktop
 
-    mkdir -p node_modules/vscode-ripgrep/bin
+    pnpm exec electron-builder \
+      --dir \
+      --projectDir packages/desktop \
+      --config electron-builder.yml \
+      -c.electronDist=${electron.dist} \
+      -c.electronVersion=${electron.version}
 
-    yarn --offline --frozen-lockfile install --no-progress
-    patchShebangs node_modules
-
-    substituteInPlace node_modules/node-gyp/gyp/pylib/gyp/input.py \
-      --replace-fail "from distutils.version import StrictVersion" "from packaging.version import Version as StrictVersion"
-
-    sed -i -e 's|path.join(.*);|"${lib.getExe ripgrep}";|' \
-      node_modules/vscode-ripgrep/lib/index.js
+    # Inject static folder into the asar
+    pushd dist/*-unpacked
+    pnpm exec asar extract resources/app.asar app-tmp
+    cp -a ../../packages/desktop/static app-tmp/static
+    pnpm exec asar pack app-tmp resources/app.asar
+    rm -rf app-tmp
+    popd
 
-    runHook postConfigure
+    runHook postBuild
   '';
 
-  yarnBuildScript = "electron-builder";
-
-  yarnBuildFlags = [
-    "--dir"
-    "-c.electronDist=${electron.dist}"
-    "-c.electronVersion=${electron.version}"
-  ];
-
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
-  };
-
-  preBuild = ''
-    node .electron-vue/build.js
-  ''; # From package.json
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/opt/marktext $out/bin
+    mkdir -p $out/lib/marktext $out/{bin,share}
 
-    install -Dm644 resources/linux/marktext.desktop $out/share/applications/marktext.desktop
+    install -Dm644 packages/desktop/build/linux/marktext.desktop \
+      $out/share/applications/marktext.desktop
 
-    pushd resources/icons/
+    # Copy the built app
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/lib/marktext
 
+    pushd packages/desktop/build/icons/
     find -maxdepth 1 -mindepth 1 -type d -exec install -DT {}/marktext.png $out/share/icons/hicolor/{}/apps/marktext.png \;
-
     find -maxdepth 1 -mindepth 1 -type d -exec install -DT {}/md.png $out/share/icons/hicolor/{}/apps/md.png \;
-
     popd
 
-    cp -r build/*-unpacked/{locales,resources{,.pak}} $out/opt/marktext
-
-    makeWrapper ${lib.getExe electron} $out/bin/marktext \
-      --add-flags $out/opt/marktext/resources/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+    makeWrapper ${lib.getExe electron} "$out/bin/marktext" \
+      --add-flags "$out/lib/marktext/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+      --inherit-argv0
 
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v";
-    branch = "develop";
-  };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     description = "Simple and elegant markdown editor, available for Linux, macOS and Windows";
@@ -172,10 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
       eduarrrd
       bot-wxt1221
     ];
-    badPlatforms = [
-      "aarch64-darwin"
-    ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
     mainProgram = "marktext";
   };
 })
