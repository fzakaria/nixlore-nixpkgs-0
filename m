From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wox: refactor derivation
Date: Sun, 28 Jun 2026 12:47:46 +0000
Message-ID: <536289.patch.e6b57959e346@nixpkgs.nixlore.dev>
In-Reply-To: <536289@nixpkgs.nixlore.dev>
References: <536289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536289/commits/e6b57959e34631d65e8b30e15c5a8ce903ea9cd7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- split sub-packages into separate derivations
- use finalAttrs
- inherit meta attributes

(cherry picked from commit 262976908b0cf26d68bdc312cbc071a6815373c6)
---
 pkgs/by-name/wo/wox/package.nix            | 162 +++------------------
 pkgs/by-name/wo/wox/plugin-host-nodejs.nix |  61 ++++++++
 pkgs/by-name/wo/wox/plugin-host-python.nix |  46 ++++++
 pkgs/by-name/wo/wox/plugin-python.nix      |  27 ++++
 pkgs/by-name/wo/wox/ui-flutter.nix         |  48 ++++++
 5 files changed, 204 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/wo/wox/plugin-host-nodejs.nix
 create mode 100644 pkgs/by-name/wo/wox/plugin-host-python.nix
 create mode 100644 pkgs/by-name/wo/wox/plugin-python.nix
 create mode 100644 pkgs/by-name/wo/wox/ui-flutter.nix

diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index 32e4df87de48..dea207002e96 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -1,22 +1,14 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
-  flutter341,
-  keybinder3,
+  callPackage,
   nodejs,
-  pnpm_9,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  python3Packages,
-  writableTmpDirAsHomeHook,
   buildGoModule,
   pkg-config,
   autoPatchelfHook,
   libxtst,
   libx11,
   libxkbcommon,
-  xorgproto,
   libayatana-appindicator,
   gtk3,
   desktop-file-utils,
@@ -24,144 +16,24 @@
   copyDesktopItems,
   makeDesktopItem,
 }:
-
-let
+buildGoModule (finalAttrs: {
+  pname = "wox";
   version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "Wox-launcher";
     repo = "Wox";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Qav2RhmhJQr2D1D3okshIrnnQuOh7V1gWbZwXR3LBAc=";
   };
 
-  metaCommon = {
-    description = "Cross-platform launcher that simply works";
-    homepage = "https://github.com/Wox-launcher/Wox";
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = [ ];
-  };
-
-  ui-flutter = flutter341.buildFlutterApplication {
-    pname = "wox-ui-flutter";
-    inherit version src;
-
-    sourceRoot = "${src.name}/wox.ui.flutter/wox";
-
-    pubspecLock = lib.importJSON ./pubspec.lock.json;
-
-    postPatch = ''
-      substituteInPlace linux/runner/my_application.cc \
-        --replace-fail "X11/Xkeysym.h" "X11/keysym.h"
-    '';
-
-    nativeBuildInputs = [ autoPatchelfHook ];
-
-    buildInputs = [
-      keybinder3
-      xorgproto
-      libx11
-      libxtst
-    ];
-
-    meta = metaCommon // {
-      mainProgram = "wox";
-      platforms = lib.platforms.linux;
-    };
-  };
-
-  plugin-host-nodejs = stdenv.mkDerivation (finalAttrs: {
-    pname = "wox-plugin-host-nodejs";
-    inherit version src;
-
-    sourceRoot = "${finalAttrs.src.name}/wox.plugin.host.nodejs";
-
-    nativeBuildInputs = [
-      nodejs
-      pnpmConfigHook
-      pnpm_9
-    ];
-
-    pnpmDeps = fetchPnpmDeps {
-      inherit (finalAttrs)
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      pnpm = pnpm_9;
-      fetcherVersion = 3;
-      hash = "sha256-cbuVQV8ih8rztERFLUHGnK63MBz8+QVmzeegYLDwcj4=";
-    };
-
-    buildPhase = ''
-      runHook preBuild
-
-      pnpm run build
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      install -Dm644 dist/index.js $out/node-host.js
-
-      runHook postInstall
-    '';
-
-    meta = metaCommon;
-  });
-
-  plugin-python = python3Packages.buildPythonApplication {
-    pname = "wox-plugin";
-    inherit version src;
-    pyproject = true;
-
-    sourceRoot = "${src.name}/wox.plugin.python";
-
-    build-system = with python3Packages; [ hatchling ];
-
-    meta = metaCommon;
-  };
-
-  plugin-host-python = python3Packages.buildPythonApplication {
-    pname = "wox-plugin-host-python";
-    inherit version src;
-    pyproject = true;
-
-    sourceRoot = "${src.name}/wox.plugin.host.python";
-
-    build-system = with python3Packages; [ hatchling ];
-
-    nativeBuildInputs = [ writableTmpDirAsHomeHook ];
-
-    buildInputs = with python3Packages; [
-      loguru
-      websockets
-      plugin-python
-    ];
-
-    dependencies = with python3Packages; [
-      loguru
-      websockets
-      plugin-python
-    ];
-
-    meta = metaCommon // {
-      mainProgram = "run";
-    };
-  };
-in
-buildGoModule {
-  pname = "wox";
-  inherit version src;
-
-  sourceRoot = "${src.name}/wox.core";
+  sourceRoot = "${finalAttrs.src.name}/wox.core";
 
   postPatch = ''
     substituteInPlace plugin/host/host_python.go \
-      --replace-fail 'n.findPythonPath(ctx), path.Join(util.GetLocation().GetHostDirectory(), "python-host.pyz")' '"env", "${plugin-host-python}/bin/run"'
+      --replace-fail \
+        'n.findPythonPath(ctx), path.Join(util.GetLocation().GetHostDirectory(), "python-host.pyz")' \
+        '"env", "${finalAttrs.passthru.plugin-host-python}/bin/run"'
     substituteInPlace plugin/host/host_nodejs.go \
       --replace-fail "/usr/bin/node" "${lib.getExe nodejs}"
     substituteInPlace util/deeplink.go \
@@ -199,8 +71,8 @@ buildGoModule {
 
   preBuild = ''
     mkdir -p resource/ui/flutter resource/hosts
-    cp -r ${ui-flutter}/app/${ui-flutter.pname} resource/ui/flutter/wox
-    cp ${plugin-host-nodejs}/node-host.js resource/hosts/node-host.js
+    cp -r ${finalAttrs.passthru.ui-flutter}/app/${finalAttrs.passthru.ui-flutter.pname} resource/ui/flutter/wox
+    cp ${finalAttrs.passthru.plugin-host-nodejs}/node-host.js resource/hosts/node-host.js
   '';
 
   # XOpenDisplay failure!
@@ -220,8 +92,18 @@ buildGoModule {
     install -Dm644 ../assets/app.png $out/share/icons/wox.png
   '';
 
-  meta = metaCommon // {
+  passthru = {
+    plugin-host-nodejs = callPackage ./plugin-host-nodejs.nix { };
+    plugin-host-python = callPackage ./plugin-host-python.nix { };
+    ui-flutter = callPackage ./ui-flutter.nix { };
+  };
+
+  meta = {
+    description = "Cross-platform launcher that simply works";
+    homepage = "https://github.com/Wox-launcher/Wox";
     mainProgram = "wox";
     platforms = lib.platforms.linux;
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/by-name/wo/wox/plugin-host-nodejs.nix b/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
new file mode 100644
index 000000000000..47ff1799ee80
--- /dev/null
+++ b/pkgs/by-name/wo/wox/plugin-host-nodejs.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  wox,
+  fetchPnpmDeps,
+  nodejs,
+  pnpmConfigHook,
+  pnpm_9,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wox-plugin-host-nodejs";
+  inherit (wox)
+    version
+    src
+    ;
+
+  sourceRoot = "${finalAttrs.src.name}/wox.plugin.host.nodejs";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    pnpm = pnpm_9;
+    fetcherVersion = 3;
+    hash = "sha256-cbuVQV8ih8rztERFLUHGnK63MBz8+QVmzeegYLDwcj4=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_9
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/index.js $out/node-host.js
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (wox.meta)
+      description
+      homepage
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/by-name/wo/wox/plugin-host-python.nix b/pkgs/by-name/wo/wox/plugin-host-python.nix
new file mode 100644
index 000000000000..1c21d9024507
--- /dev/null
+++ b/pkgs/by-name/wo/wox/plugin-host-python.nix
@@ -0,0 +1,46 @@
+{
+  python3Packages,
+  callPackage,
+  wox,
+  writableTmpDirAsHomeHook,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "wox-plugin-host-python";
+  inherit (wox) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/wox.plugin.host.python";
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  buildInputs = with python3Packages; [
+    loguru
+    websockets
+    finalAttrs.passthru.plugin-python
+  ];
+
+  dependencies = with python3Packages; [
+    loguru
+    websockets
+    finalAttrs.passthru.plugin-python
+  ];
+
+  passthru = {
+    plugin-python = callPackage ./plugin-python.nix { };
+  };
+
+  meta = {
+    inherit (wox.meta)
+      description
+      homepage
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/by-name/wo/wox/plugin-python.nix b/pkgs/by-name/wo/wox/plugin-python.nix
new file mode 100644
index 000000000000..e42b56dcfc9a
--- /dev/null
+++ b/pkgs/by-name/wo/wox/plugin-python.nix
@@ -0,0 +1,27 @@
+{
+  python3Packages,
+  wox,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "wox-plugin";
+  inherit (wox)
+    version
+    src
+    ;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/wox.plugin.python";
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  meta = {
+    inherit (wox.meta)
+      description
+      homepage
+      license
+      maintainers
+      ;
+  };
+})
diff --git a/pkgs/by-name/wo/wox/ui-flutter.nix b/pkgs/by-name/wo/wox/ui-flutter.nix
new file mode 100644
index 000000000000..c5f9e998a2fc
--- /dev/null
+++ b/pkgs/by-name/wo/wox/ui-flutter.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  flutter341,
+  wox,
+  autoPatchelfHook,
+  keybinder3,
+  xorgproto,
+  libx11,
+  libxtst,
+}:
+flutter341.buildFlutterApplication (finalAttrs: {
+  pname = "wox-ui-flutter";
+  inherit (wox)
+    version
+    src
+    ;
+
+  postPatch = ''
+    substituteInPlace linux/runner/my_application.cc \
+      --replace-fail "X11/Xkeysym.h" "X11/keysym.h"
+  '';
+
+  sourceRoot = "${finalAttrs.src.name}/wox.ui.flutter/wox";
+
+  pubspecLock = lib.importJSON ./pubspec.lock.json;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    keybinder3
+    xorgproto
+    libx11
+    libxtst
+  ];
+
+  meta = {
+    inherit (wox.meta)
+      description
+      homepage
+      mainProgram
+      platforms
+      license
+      maintainers
+      ;
+  };
+})
