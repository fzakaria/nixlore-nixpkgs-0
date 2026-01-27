From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvitop: 1.6.1 -> 1.6.2
Date: Tue, 27 Jan 2026 19:48:10 +0000
Message-ID: <484486.patch.ad5295bda0f4@nixpkgs.nixlore.dev>
In-Reply-To: <484486@nixpkgs.nixlore.dev>
References: <484486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484486/commits/ad5295bda0f4741e24711f7f24f74fd1e08d8eea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XuehaiPan/nvitop/compare/v1.6.1...v1.6.2

Changelog: https://github.com/XuehaiPan/nvitop/releases/tag/v1.6.2
---
 pkgs/by-name/nv/nvitop/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/nv/nvitop/package.nix b/pkgs/by-name/nv/nvitop/package.nix
index b955732b809e..7c6e36c6866c 100644
--- a/pkgs/by-name/nv/nvitop/package.nix
+++ b/pkgs/by-name/nv/nvitop/package.nix
@@ -5,16 +5,16 @@
   versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nvitop";
-  version = "1.6.1";
+  version = "1.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XuehaiPan";
     repo = "nvitop";
-    tag = "v${version}";
-    hash = "sha256-CPx69Gp0n715q7ZoL0s19+IUdS1+vjw+49es2vzEFWg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CaQO20PF/fVGybyrt2OGASYsKAJsmJkOGis1ff/OOIs=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -26,7 +26,6 @@ python3Packages.buildPythonApplication rec {
     nvidia-ml-py
   ];
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
@@ -36,9 +35,9 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Interactive NVIDIA-GPU process viewer, the one-stop solution for GPU process management";
     homepage = "https://github.com/XuehaiPan/nvitop";
-    changelog = "https://github.com/XuehaiPan/nvitop/releases/tag/v${version}";
+    changelog = "https://github.com/XuehaiPan/nvitop/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = with lib.platforms; linux;
   };
-}
+})
