From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pascube: init at 1.5.1
Date: Fri, 08 Aug 2025 05:19:08 +0000
Message-ID: <431925.patch.bbde78abe721@nixpkgs.nixlore.dev>
In-Reply-To: <431925@nixpkgs.nixlore.dev>
References: <431925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431925/commits/bbde78abe721b5f9d46ae581a0dd30fcf3d39430
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pascube/package.nix | 97 +++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/pa/pascube/package.nix

diff --git a/pkgs/by-name/pa/pascube/package.nix b/pkgs/by-name/pa/pascube/package.nix
new file mode 100644
index 000000000000..ad032aa3eb83
--- /dev/null
+++ b/pkgs/by-name/pa/pascube/package.nix
@@ -0,0 +1,97 @@
+{
+  autoPatchelfHook,
+  copyDesktopItems,
+  fetchFromGitHub,
+  fpc,
+  lazarus-qt6,
+  lib,
+  libGLU,
+  makeDesktopItem,
+  nix-update-script,
+  qt6Packages,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pascube";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "benjamimgois";
+    repo = "pascube";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-djkrMgX3RTTXSLISYpBfdyCIh3/WWODxd473M53iFKE=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    fpc
+    lazarus-qt6
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6Packages.libqtpas
+    qt6Packages.qtbase
+  ];
+
+  runtimeDependencies = [
+    libGLU
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    HOME=$(mktemp -d) lazbuild \
+      --lazarusdir=${lazarus-qt6}/share/lazarus \
+      --primary-config-path=$out \
+      --widgetset=qt6 \
+      pascube.lpi
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 pascube $out/bin/pascube
+    for sz in 128x128 256x256 512x512; do
+      install -Dm644 "data/icons/''${sz}/pascube.png" \
+        "$out/share/icons/hicolor/''${sz}/apps/pascube.png"
+    done
+    install -Dm644 "data/skybox.png" "$out/share/pascube/skybox.png"
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "pascube";
+      desktopName = "pasCube";
+      comment = finalAttrs.meta.description;
+      exec = finalAttrs.meta.mainProgram;
+      icon = "pascube";
+      terminal = false;
+      categories = [
+        "Graphics"
+        "Education"
+        "Qt"
+      ];
+    })
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      --set QT_QPA_PLATFORM xcb
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple OpenGL spinning cube written in Pascal";
+    homepage = "https://github.com/benjamimgois/pascube";
+    changelog = "https://github.com/benjamimgois/pascube/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ RoGreat ];
+    mainProgram = "pascube";
+    platforms = lib.platforms.linux;
+  };
+})
