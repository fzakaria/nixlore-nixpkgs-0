From: =?utf-8?q?Efe_K=C3=BC=C3=A7=C3=BCkvardar?= <proturkgamerefe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] the-island-of-linux: init at 1.1.3
Date: Thu, 10 Dec 2026 09:15:32 +0000
Message-ID: <600246.patch.bffe547cbff9@nixpkgs.nixlore.dev>
In-Reply-To: <600246@nixpkgs.nixlore.dev>
References: <600246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600246/commits/bffe547cbff97364fa51e23ae21f528b82bd2876
X-GitHub-Login: Efon845939
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../th/the-island-of-linux/package.nix        | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/th/the-island-of-linux/package.nix

diff --git a/pkgs/by-name/th/the-island-of-linux/package.nix b/pkgs/by-name/th/the-island-of-linux/package.nix
new file mode 100644
index 000000000000..e4f6935f7e39
--- /dev/null
+++ b/pkgs/by-name/th/the-island-of-linux/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  qt6,
+  kdePackages,
+  pipewire,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.psutil
+    ps.pyside6
+  ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "the-island-of-linux";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "Efon845939";
+    repo = "the-island-of-linux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PJQOfSvKgLUpxDw1C55Sxu/Jol5dKYvIQhqPBfgJiBU=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    python3
+    qt6.qtbase
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtmultimedia
+    kdePackages.kwindowsystem
+    kdePackages.libkscreen
+    kdePackages.kcmutils
+    pipewire
+    pythonEnv
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    python3 build_native.py --python-bin "${pythonEnv}/bin/python3"
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    python3 install.py --prefix "$out" --python-bin "${pythonEnv}/bin/python3"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dynamic Island plasmoid, system safelock, and Wayland glass bridge for KDE Plasma 6";
+    homepage = "https://github.com/Efon845939/the-island-of-linux";
+    changelog = "https://github.com/Efon845939/the-island-of-linux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ Efon845939 ];
+    mainProgram = "island-resource-guard";
+    platforms = lib.platforms.linux;
+  };
+})
