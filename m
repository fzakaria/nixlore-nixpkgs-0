From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexwalk: init at 2.2.1
Date: Tue, 01 Dec 2026 11:04:13 +0000
Message-ID: <596059.patch.e889043c3f61@nixpkgs.nixlore.dev>
In-Reply-To: <596059@nixpkgs.nixlore.dev>
References: <596059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596059/commits/e889043c3f616095bb56e371a73cc683b61c1d47
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/he/hexwalk/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/he/hexwalk/package.nix

diff --git a/pkgs/by-name/he/hexwalk/package.nix b/pkgs/by-name/he/hexwalk/package.nix
new file mode 100644
index 000000000000..7c423416362c
--- /dev/null
+++ b/pkgs/by-name/he/hexwalk/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  lzo,
+  qt6,
+  xz,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hexwalk";
+  version = "2.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "gcarmix";
+    repo = "HexWalk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BzgDW1v5BjI5jsRQZ6VPzcFsLQTP58/hg4he5p28cYM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    lzo
+    qt6.qtbase
+    qt6.qtcharts
+    xz
+  ];
+
+  meta = {
+    description = "Hex Viewer/Editor/Analyzer";
+    homepage = "https://www.hexwalk.com/";
+    changelog = "https://github.com/gcarmix/HexWalk/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "hexwalk";
+  };
+})
