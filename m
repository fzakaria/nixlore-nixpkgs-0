From: "MiyakoMeow" <110924386+MiyakoMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lampghost: init at 0.3.1
Date: Tue, 02 Sep 2025 15:07:34 +0000
Message-ID: <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
In-Reply-To: <439591@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591/commits/17a544d220351550fcb673b79e1ab25c0c54bf57
X-GitHub-Login: brightmeows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lampghost/package.nix | 116 ++++++++++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/la/lampghost/package.nix

diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
new file mode 100644
index 000000000000..f373b1029d4e
--- /dev/null
+++ b/pkgs/by-name/la/lampghost/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  stdenv,
+  pkgs,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  copyDesktopItems,
+  makeDesktopItem,
+  autoPatchelfHook,
+  wrapGAppsHook3,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "lampghost";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Catizard";
+    repo = "lampghost";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ok4dP4I1UJrJNcc+iMt58r4xpV5siH5b1aEcgVZ/beY=";
+  };
+
+  vendorHash = "sha256-b2nWUsZjdNR2lmY9PPEhba/NsOn1K4nLDZhv71zxAK8=";
+
+  env = {
+    CGO_ENABLED = 1;
+    npmDeps = fetchNpmDeps {
+      src = "${finalAttrs.src}/frontend";
+      hash = "sha256-YYF6RfA3uE65QdwuJMV+NSvGYtmZRxwrVbQtijNyHRE=";
+    };
+    npmRoot = "frontend";
+  };
+
+  nativeBuildInputs = [
+    pkgs.wails
+    pkgs.pkg-config
+    copyDesktopItems
+    npmHooks.npmConfigHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    pkgs.gsettings-desktop-schemas
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs =
+    [ ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux (
+      with pkgs;
+      [
+        webkitgtk_4_1
+        gtk3
+        libsoup_3
+        glib-networking
+        libx11
+        libxcursor
+        libxrandr
+        libxinerama
+        libxi
+        libxxf86vm
+        libxfixes
+        libxext
+        libxcomposite
+        libxdamage
+        libxrender
+        xvfb
+        xorg-server
+        at-spi2-core
+      ]
+    );
+
+  buildPhase = ''
+    runHook preBuild
+
+    wails build -m -trimpath -devtools ${lib.optionalString stdenv.hostPlatform.isLinux "-tags webkit2_41"} -o lampghost
+
+    runHook postBuild
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "lampghost";
+      exec = "lampghost";
+      desktopName = "LampGhost";
+      comment = "Offline & Cross-platform beatoraja lamp viewer and more";
+      categories = [ "Game" ];
+      startupNotify = true;
+      keywords = [ "beatoraja" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0755 build/bin/lampghost $out/bin/lampghost
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Offline & Cross-platform beatoraja lamp viewer and more";
+    homepage = "https://github.com/Catizard/lampghost";
+    changelog = "https://github.com/Catizard/lampghost/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "lampghost";
+    maintainers = with lib.maintainers; [ MiyakoMeow ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
