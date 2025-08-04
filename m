From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtappinstancemanager: init at 1.3.0
Date: Mon, 04 Aug 2025 20:31:24 +0000
Message-ID: <431017.patch.29dcdca5c303@nixpkgs.nixlore.dev>
In-Reply-To: <431017@nixpkgs.nixlore.dev>
References: <431017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431017/commits/29dcdca5c303748381f0c73297e59aaa5c37c77b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt/qtappinstancemanager/package.nix       | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/qt/qtappinstancemanager/package.nix

diff --git a/pkgs/by-name/qt/qtappinstancemanager/package.nix b/pkgs/by-name/qt/qtappinstancemanager/package.nix
new file mode 100644
index 000000000000..c513a190740c
--- /dev/null
+++ b/pkgs/by-name/qt/qtappinstancemanager/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qtappinstancemanager";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "oclero";
+    repo = "qtappinstancemanager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/zvNR/RHNV19ZI8d+58sotWxY16q2a7wWIBuKO52H5M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Single application instance manager for Qt6";
+    homepage = "https://github.com/oclero/qtappinstancemanager";
+    changelog = "https://github.com/oclero/qtappinstancemanager/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ normalcea ];
+    mainProgram = "qtappinstancemanager";
+    platforms = lib.platforms.all;
+  };
+})
