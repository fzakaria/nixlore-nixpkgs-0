From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zequel: init at 1.2.3
Date: Thu, 24 Sep 2026 08:50:20 +0000
Message-ID: <566428.patch.60c48caf7ea0@nixpkgs.nixlore.dev>
In-Reply-To: <566428@nixpkgs.nixlore.dev>
References: <566428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566428/commits/60c48caf7ea06e738d6b69932098d903ef0a8652
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initial
---
 .../ze/zequel/bump-better-sqlite3.patch       |  91 +++++++++++++
 pkgs/by-name/ze/zequel/package.nix            | 126 ++++++++++++++++++
 2 files changed, 217 insertions(+)
 create mode 100644 pkgs/by-name/ze/zequel/bump-better-sqlite3.patch
 create mode 100644 pkgs/by-name/ze/zequel/package.nix

diff --git a/pkgs/by-name/ze/zequel/bump-better-sqlite3.patch b/pkgs/by-name/ze/zequel/bump-better-sqlite3.patch
new file mode 100644
index 000000000000..92fa75bef17d
--- /dev/null
+++ b/pkgs/by-name/ze/zequel/bump-better-sqlite3.patch
@@ -0,0 +1,91 @@
+diff --git a/package-lock.json b/package-lock.json
+index 59e5797..49a35cf 100644
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -1,12 +1,12 @@
+ {
+   "name": "zequel",
+-  "version": "1.2.0",
++  "version": "1.2.3",
+   "lockfileVersion": 3,
+   "requires": true,
+   "packages": {
+     "": {
+       "name": "zequel",
+-      "version": "1.2.0",
++      "version": "1.2.3",
+       "hasInstallScript": true,
+       "license": "MIT",
+       "dependencies": {
+@@ -24,7 +24,7 @@
+         "@vue-flow/minimap": "^1.5.4",
+         "@vueuse/core": "^11.3.0",
+         "archiver": "^7.0.1",
+-        "better-sqlite3": "^11.6.0",
++        "better-sqlite3": "^13.0.3",
+         "class-variance-authority": "^0.7.1",
+         "clsx": "^2.1.1",
+         "csv-parse": "^6.1.0",
+@@ -4681,23 +4681,24 @@
+       }
+     },
+     "node_modules/better-sqlite3": {
+-      "version": "11.10.0",
+-      "resolved": "https://registry.npmjs.org/better-sqlite3/-/better-sqlite3-11.10.0.tgz",
+-      "integrity": "sha512-EwhOpyXiOEL/lKzHz9AW1msWFNzGc/z+LzeB3/jnFJpxu+th2yqvzsSWas1v9jgs9+xiXJcD5A8CJxAG2TaghQ==",
+-      "hasInstallScript": true,
++      "version": "13.0.3",
++      "resolved": "https://registry.npmjs.org/better-sqlite3/-/better-sqlite3-13.0.3.tgz",
++      "integrity": "sha512-RbOBxmLBG8uvFUc15X9+9SFemKcQ0WBuISBVkpuiaUB2qblC8UWlHEjdWVoZ8AdhSwmoEgsiXKfopX0CQxaACQ==",
+       "license": "MIT",
+       "dependencies": {
+-        "bindings": "^1.5.0",
+-        "prebuild-install": "^7.1.1"
++        "node-addon-api": "^8.0.0"
++      },
++      "engines": {
++        "node": ">=22"
+       }
+     },
+-    "node_modules/bindings": {
+-      "version": "1.5.0",
+-      "resolved": "https://registry.npmjs.org/bindings/-/bindings-1.5.0.tgz",
+-      "integrity": "sha512-p2q/t/mhvuOj/UeLlV6566GD/guowlr0hHxClI0W9m7MWYkL1F0hLo+0Aexs9HSPCtR1SXQ0TD3MMKrXZajbiQ==",
++    "node_modules/better-sqlite3/node_modules/node-addon-api": {
++      "version": "8.9.2",
++      "resolved": "https://registry.npmjs.org/node-addon-api/-/node-addon-api-8.9.2.tgz",
++      "integrity": "sha512-VijLXbi3UACN69I0JVXJsX4tjACjNoQDgv2gTF6sx2wWEi8tkSg2eX8p5gSIFi8z2+DL3oHmY6OyKce38SDolg==",
+       "license": "MIT",
+-      "dependencies": {
+-        "file-uri-to-path": "1.0.0"
++      "engines": {
++        "node": "^18 || ^20 || >= 21"
+       }
+     },
+     "node_modules/birpc": {
+@@ -6999,12 +7000,6 @@
+       "dev": true,
+       "license": "MIT"
+     },
+-    "node_modules/file-uri-to-path": {
+-      "version": "1.0.0",
+-      "resolved": "https://registry.npmjs.org/file-uri-to-path/-/file-uri-to-path-1.0.0.tgz",
+-      "integrity": "sha512-0Zt+s3L7Vf1biwWZ29aARiVYLx7iMGnEUl9x33fbB/j3jR81u/O2LbqK+Bm1CDSNDKVtJ/YjwY7TUd5SkeLQLw==",
+-      "license": "MIT"
+-    },
+     "node_modules/filelist": {
+       "version": "1.0.4",
+       "resolved": "https://registry.npmjs.org/filelist/-/filelist-1.0.4.tgz",
+diff --git a/package.json b/package.json
+index b2200cb..48d05aa 100644
+--- a/package.json
++++ b/package.json
+@@ -49,7 +49,7 @@
+     "@vue-flow/minimap": "^1.5.4",
+     "@vueuse/core": "^11.3.0",
+     "archiver": "^7.0.1",
+-    "better-sqlite3": "^11.6.0",
++    "better-sqlite3": "^13.0.3",
+     "class-variance-authority": "^0.7.1",
+     "clsx": "^2.1.1",
+     "csv-parse": "^6.1.0",
diff --git a/pkgs/by-name/ze/zequel/package.nix b/pkgs/by-name/ze/zequel/package.nix
new file mode 100644
index 000000000000..11e76fb723c1
--- /dev/null
+++ b/pkgs/by-name/ze/zequel/package.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkg-config,
+  libsecret,
+  python3,
+  makeShellWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  imagemagick,
+  removeReferencesTo,
+  electron,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [ ps.setuptools ]);
+in
+buildNpmPackage (finalAttrs: {
+  pname = "zequel";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "zequel-labs";
+    repo = "zequel";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-0L4OyNddRYKI/7BR3TjcAtO2zzWn1pByKwSIypYy/eo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # Upstream better-sqlite3 11.x uses outdated V8 C++ APIs that fail to compile
+    # against modern Electron headers (V8 pointer sandboxing). Bumping to 13.x
+    # switches to ABI-stable Node-API.
+    ./bump-better-sqlite3.patch
+  ];
+
+  npmDepsHash = "sha256-RF0i/eV4Mf+N5Qz25TEt9U4GMX5pimpZUxQp13Oo19I=";
+
+  nativeBuildInputs = [
+    pkg-config
+    pythonEnv
+    makeShellWrapper
+    copyDesktopItems
+    imagemagick
+    removeReferencesTo
+  ];
+
+  buildInputs = [
+    libsecret
+  ];
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    PYTHON = "${pythonEnv}/bin/python3";
+  };
+
+  preBuild = ''
+    # Rebuild better-sqlite3 against Electron headers
+    pushd node_modules/better-sqlite3
+    rm -rf prebuilds
+    npm run build-release --offline --nodedir="${electron.headers}"
+    rm -rf build/Release/{.deps,obj,obj.target,test_extension.node}
+    find build -type f -exec ${lib.getExe removeReferencesTo} -t "${electron.headers}" {} +
+    popd
+  '';
+
+  dontNpmInstall = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --production
+
+    mkdir -p $out/share/zequel
+    cp -r out node_modules package.json resources $out/share/zequel/
+
+    for size in 16 24 32 48 64 128 256 512; do
+      mkdir -p "$out/share/icons/hicolor/''${size}x''${size}/apps"
+      magick resources/icon-1024.png -resize "''${size}x''${size}" "$out/share/icons/hicolor/''${size}x''${size}/apps/zequel.png"
+    done
+    install -Dm644 resources/icon-1024.png "$out/share/icons/hicolor/1024x1024/apps/zequel.png"
+    install -Dm644 resources/icon-1024.png "$out/share/pixmaps/zequel.png"
+
+    makeShellWrapper ${lib.getExe electron} $out/bin/zequel \
+      --inherit-argv0 \
+      --add-flags $out/share/zequel \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime}}" \
+      --set-default NODE_ENV production \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libsecret
+          stdenv.cc.cc.lib
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "zequel";
+      exec = "zequel %U";
+      icon = "zequel";
+      desktopName = "Zequel";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Development"
+        "Database"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Modern, open-source database management GUI";
+    homepage = "https://github.com/zequel-labs/zequel";
+    license = lib.licenses.elastic20;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    mainProgram = "zequel";
+    platforms = electron.meta.platforms;
+  };
+})
