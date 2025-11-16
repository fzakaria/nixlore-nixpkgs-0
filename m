From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolblex: init at 0.17
Date: Sun, 16 Nov 2025 20:13:58 +0000
Message-ID: <462355.patch.00e1a7da0b3d@nixpkgs.nixlore.dev>
In-Reply-To: <462355@nixpkgs.nixlore.dev>
References: <462355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462355/commits/00e1a7da0b3d55456a02019761e5e9107b47b46e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolblex/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/to/toolblex/package.nix

diff --git a/pkgs/by-name/to/toolblex/package.nix b/pkgs/by-name/to/toolblex/package.nix
new file mode 100644
index 000000000000..a948b7124e21
--- /dev/null
+++ b/pkgs/by-name/to/toolblex/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "toolblex";
+  version = "0.17";
+
+  src = fetchFromGitHub {
+    owner = "emericg";
+    repo = "toolBLEx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bDRrUm/3ZHi+L8o+2XIUyPJh5KFcsgxLC6610qdSwCY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtcharts
+    qt6.qtconnectivity
+    qt6.qtgraphs
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    description = "Bluetooth Low Energy (and Classic) device scanner and analyzer";
+    homepage = "https://github.com/emericg/toolBLEx";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ fgaz ];
+    mainProgram = "toolBLEx";
+    platforms = lib.platforms.all;
+  };
+})
