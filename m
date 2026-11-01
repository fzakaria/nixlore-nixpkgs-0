From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensordict: 0.15.3 -> 0.15.4
Date: Sun, 01 Nov 2026 12:02:09 +0000
Message-ID: <581725.patch.b95f103785e0@nixpkgs.nixlore.dev>
In-Reply-To: <581725@nixpkgs.nixlore.dev>
References: <581725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581725/commits/b95f103785e044a40d0ef4ee9cc929f9044155fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.15.3...v0.15.4

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.15.4
---
 pkgs/development/python-modules/tensordict/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index ba270d3db8d2..a0ad858596fd 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.15.3";
+  version = "0.15.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CCTStWJub3RDYQHQH0zFJcqCvEWRNpTtdVTvRC/uOz8=";
+    hash = "sha256-DHiYyuI8A99yQJ43VdyOHSc00spFiXKYBuW1cX52VPM=";
   };
 
   build-system = [
@@ -72,6 +72,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # Tests upstream's CI installer script (.github/scripts/install_ci_tool.sh), irrelevant here
+    "test_ci_installer_checks_before_execution"
+
     # TypeError: not all arguments converted during string formatting
     "test_dtensor"
 
