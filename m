From: "Byeonghoon Yoo" <bhyoo@bhyoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krema: init at 0.13.0
Date: Tue, 06 Oct 2026 03:35:01 +0000
Message-ID: <570731.patch.a5d264e82fc3@nixpkgs.nixlore.dev>
In-Reply-To: <570731@nixpkgs.nixlore.dev>
References: <570731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570731/commits/a5d264e82fc3bbd30e9edfffbb9188f4af0ac83e
X-GitHub-Login: isac322
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Anthropic claude-opus-5-5)

Assisted-by: omp (OpenAI gpt-6.1-sol)
---
 pkgs/by-name/kr/krema/package.nix | 74 +++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/kr/krema/package.nix

diff --git a/pkgs/by-name/kr/krema/package.nix b/pkgs/by-name/kr/krema/package.nix
new file mode 100644
index 000000000000..d2af231b02b4
--- /dev/null
+++ b/pkgs/by-name/kr/krema/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  kdePackages,
+  qt6,
+  spirv-tools,
+  wayland,
+  wayland-scanner,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "krema";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "isac322";
+    repo = "krema";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lI2XrRxjiSYr1UNgO+tZZSu+wLFPTVapTM8cAvm59V8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
+    spirv-tools
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtshadertools
+    qt6.qtwayland
+    kdePackages.kcolorscheme
+    kdePackages.kconfig
+    kdePackages.kcoreaddons
+    kdePackages.kcrash
+    kdePackages.kdbusaddons
+    kdePackages.kglobalaccel
+    kdePackages.ki18n
+    kdePackages.kiconthemes
+    kdePackages.kirigami
+    kdePackages.kirigami-addons
+    kdePackages.kitemmodels
+    kdePackages.kpipewire
+    kdePackages.kservice
+    kdePackages.kwindowsystem
+    kdePackages.kxmlgui
+    kdePackages.layer-shell-qt
+    kdePackages.plasma-workspace
+    wayland
+  ];
+
+  meta = {
+    description = "Lightweight Wayland-native dock for KDE Plasma 6";
+    homepage = "https://krema.bhyoo.com/";
+    changelog = "https://github.com/isac322/krema/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      gpl3Plus
+      mit-cmu
+    ];
+    maintainers = with lib.maintainers; [ isac322 ];
+    mainProgram = "krema";
+    platforms = lib.platforms.linux;
+  };
+})
