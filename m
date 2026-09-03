From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stowaway: init at 1.0.1
Date: Thu, 03 Sep 2026 09:09:57 +0000
Message-ID: <559459.patch.c15e9c343a76@nixpkgs.nixlore.dev>
In-Reply-To: <559459@nixpkgs.nixlore.dev>
References: <559459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559459/commits/c15e9c343a7661553e3fd50e6f6936bddd864c10
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.7 Flash)
---
 pkgs/by-name/st/stowaway/package.nix | 86 ++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/st/stowaway/package.nix

diff --git a/pkgs/by-name/st/stowaway/package.nix b/pkgs/by-name/st/stowaway/package.nix
new file mode 100644
index 000000000000..f47fdecf8352
--- /dev/null
+++ b/pkgs/by-name/st/stowaway/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  quickshell,
+  cliphist,
+  wl-clipboard,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stowaway";
+  version = "1.0.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AstraSuite";
+    repo = "Stowaway";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8IQvpDudoADAkdtPHuretEnTJDYqUDVvmj8bbH5Wj1M=";
+  };
+
+  postPatch = ''
+    substituteInPlace launcher/main.cpp \
+      --replace-fail '/etc/xdg/quickshell/astra-stowaway/shell.qml' "$out/etc/xdg/quickshell/astra-stowaway/shell.qml" \
+      --replace-fail '"/usr/lib/qt6/qml"' "\"$out/lib/qt6/qml\"" \
+      --replace-fail '"/usr/lib/qt6/qml/Astra/Stowaway"' "\"$out/lib/qt6/qml/Astra/Stowaway\""
+    substituteInPlace assets/stowaway.service \
+      --replace-fail 'ExecStart=stowaway' "ExecStart=$out/bin/stowaway"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "STOWAWAY_VERSION" finalAttrs.version)
+    (lib.cmakeFeature "INSTALL_QSCONFDIR" "${placeholder "out"}/etc/xdg/quickshell/astra-stowaway")
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          quickshell
+          cliphist
+          wl-clipboard
+        ]
+      }
+      --prefix QML2_IMPORT_PATH : "$out/lib/qt6/qml"
+    )
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "stowaway --version";
+    };
+  };
+
+  meta = {
+    description = "Modern Wayland clipboard manager and emoji picker overlay";
+    homepage = "https://github.com/AstraSuite/Stowaway";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "stowaway";
+    platforms = lib.platforms.linux;
+  };
+})
