From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlas-file-manager: init at 1.2.0
Date: Mon, 31 Aug 2026 14:01:23 +0000
Message-ID: <558408.patch.ed00285822d8@nixpkgs.nixlore.dev>
In-Reply-To: <558408@nixpkgs.nixlore.dev>
References: <558408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558408/commits/ed00285822d826c42152969083155126c23c1442
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../by-name/at/atlas-file-manager/package.nix | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/at/atlas-file-manager/package.nix

diff --git a/pkgs/by-name/at/atlas-file-manager/package.nix b/pkgs/by-name/at/atlas-file-manager/package.nix
new file mode 100644
index 000000000000..f3fe0ab39784
--- /dev/null
+++ b/pkgs/by-name/at/atlas-file-manager/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  qt6,
+  exiv2,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "atlas-file-manager";
+  version = "1.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AstraSuite";
+    repo = "Atlas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l/jdB90oPVxFG5LlylQxYskYJN+av+MGjiy4jh5Il6s=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/main.cpp \
+      --replace-fail 'app.setApplicationVersion("1.0.0");' 'app.setApplicationVersion("${finalAttrs.version}");'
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
+    qt6.qtmultimedia
+    exiv2
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "ATLAS_VERSION" finalAttrs.version)
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "QT_QPA_PLATFORM=offscreen atlas --version";
+    };
+  };
+
+  meta = {
+    description = "File manager for Caelestia";
+    homepage = "https://github.com/AstraSuite/Atlas";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "atlas";
+    platforms = lib.platforms.linux;
+  };
+})
