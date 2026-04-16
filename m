From: "phyrophone" <255566614+phyrophone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tux-manager: init at 1.0.8
Date: Thu, 16 Apr 2026 14:42:43 +0000
Message-ID: <510611.patch.cc4f6fdfec10@nixpkgs.nixlore.dev>
In-Reply-To: <510611@nixpkgs.nixlore.dev>
References: <510611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510611/commits/cc4f6fdfec10d7b461f97a4e0661b5934ee2f487
X-GitHub-Login: phyrophone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tux-manager/package.nix | 79 +++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/tu/tux-manager/package.nix

diff --git a/pkgs/by-name/tu/tux-manager/package.nix b/pkgs/by-name/tu/tux-manager/package.nix
new file mode 100644
index 000000000000..8d9a59576b42
--- /dev/null
+++ b/pkgs/by-name/tu/tux-manager/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  versionCheckHook,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tux-manager";
+  version = "1.0.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "benapetr";
+    repo = "TuxManager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l59z4YcXzpXddxbDQhZvQ1QGsXTr2/e7DzPdttsawoc=";
+  };
+
+  nativeBuildInputs = with qt6; [
+    qmake
+    wrapQtAppsHook
+  ];
+  buildInputs = with qt6; [ qtbase ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    # qmake's qtPrepareTool() hardcodes tool lookups to qtbase's own store
+    # path at mkspecs-generation time, but nixpkgs ships lrelease in
+    # qt6.qttools instead. Point it at the real binary explicitly.
+    qmake6 $src/src "QT_TOOL.lrelease.binary=${qt6.qttools}/bin/lrelease"
+
+    runHook postConfigure
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp tux-manager $out/bin/tux-manager
+
+    mkdir -p $out/share/icons/hicolor/scalable/apps/
+    cp ${finalAttrs.src}/src/tux_manager_icon.svg $out/share/icons/hicolor/scalable/apps/tux_manager_icon.svg
+
+    mkdir -p $out/share/applications
+    cp ${finalAttrs.src}/packaging/data/io.github.benapetr.TuxManager.desktop $out/share/applications/io.github.benapetr.TuxManager.desktop
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  qtWrapperArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "/run/opengl-driver/lib"
+  ];
+
+  meta = {
+    description = "Linux system monitor inspired by Windows Task Manager";
+    longDescription = "A Linux Task Manager alternative built with Qt6, inspired by the Windows Task Manager but designed to go further - providing deep visibility into system processes, performance metrics, users, and services.";
+    mainProgram = "tux-manager";
+    homepage = "https://github.com/benapetr/TuxManager";
+    downloadPage = "https://github.com/benapetr/TuxManager/releases/";
+    changelog = "https://github.com/benapetr/TuxManager/blob/master/CHANGELOG.md#${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ phyrophone ];
+  };
+})
