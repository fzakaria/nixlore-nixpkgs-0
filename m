From: "qrzbing" <qrzbing@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 03:56:39 +0000
Message-ID: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
In-Reply-To: <488581@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581/commits/96fcf34d36ad99b87ad4d1c633f0f7e4124f51ee
X-GitHub-Login: qrzbing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picgo/launcher.cjs |  12 +++
 pkgs/by-name/pi/picgo/package.nix  | 120 +++++++++++++++++++++++++++++
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/pi/picgo/launcher.cjs
 create mode 100644 pkgs/by-name/pi/picgo/package.nix

diff --git a/pkgs/by-name/pi/picgo/launcher.cjs b/pkgs/by-name/pi/picgo/launcher.cjs
new file mode 100644
index 000000000000..52057e16628c
--- /dev/null
+++ b/pkgs/by-name/pi/picgo/launcher.cjs
@@ -0,0 +1,12 @@
+const { app } = require("electron");
+const path = require("path");
+
+// Set application name (determines config directory as ~/.config/picgo)
+app.setName("picgo");
+
+if (process.platform === "linux") {
+  app.setDesktopName("picgo.desktop");
+}
+
+// Load main process
+require(path.join(__dirname, "dist_electron/main/index.js"));
diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
new file mode 100644
index 000000000000..7b283e9ec5a3
--- /dev/null
+++ b/pkgs/by-name/pi/picgo/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs_22,
+  pnpm,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  electron_38,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "picgo";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "Molunerfinn";
+    repo = "PicGo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M3cA17DoPXfldvq1vjF3P9HEXGkd+TXFuTr95iqIWsQ=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) version src;
+    pname = "picgo";
+    hash = "sha256-BfKTZy9NBfBj0MwREoxYmyvhfXP4FlADam2SwNTOJ2U=";
+    fetcherVersion = 3; # lockfileVersion 9.0 corresponds to fetcherVersion 3
+  };
+
+  nativeBuildInputs = [
+    nodejs_22
+    pnpm
+    pnpmConfigHook
+    makeWrapper
+    copyDesktopItems
+    writableTmpDirAsHomeHook
+  ];
+
+  env = {
+    NODE_ENV = "development";
+  };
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
+    # Create application directory
+    mkdir -p $out/lib/picgo
+
+    # Copy build outputs
+    cp -r dist_electron $out/lib/picgo/
+    cp -r public $out/lib/picgo/
+    cp package.json $out/lib/picgo/
+    cp -r node_modules $out/lib/picgo/
+
+    # Create launcher script to set application name
+    cp ${./launcher.cjs} $out/lib/picgo/.launcher.cjs
+
+    # Create startup script
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe electron_38} $out/bin/picgo \
+      --add-flags "$out/lib/picgo/.launcher.cjs" \
+      --add-flags "--name picgo" \
+      --set NODE_ENV production \
+      --set-default ELECTRON_OZONE_PLATFORM_HINT auto \
+      --chdir "$out/lib/picgo"
+
+    # Install icons
+    for size in 256x256 512x512; do
+      if [ -f "build/icons/$size.png" ]; then
+        mkdir -p $out/share/icons/hicolor/$size/apps
+        cp "build/icons/$size.png" $out/share/icons/hicolor/$size/apps/picgo.png
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "picgo";
+      desktopName = "PicGo";
+      genericName = "Picture Uploader";
+      comment = "A simple & beautiful tool for pictures uploading";
+      exec = "picgo %U";
+      icon = "picgo";
+      categories = [
+        "Utility"
+        "Graphics"
+      ];
+      mimeTypes = [ "x-scheme-handler/picgo" ];
+      startupWMClass = "picgo";
+    })
+  ];
+
+  meta = {
+    description = "Simple tool for uploading pictures";
+    longDescription = ''
+      PicGo is a simple & beautiful tool for uploading pictures built by `electron-vue`.
+      It supports uploading images to various cloud storage services and clipboard management.
+      The application features a plugin system for extending functionality.
+    '';
+    homepage = "https://picgo.app";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "picgo";
+    maintainers = with lib.maintainers; [ qrzbing ];
+  };
+})
