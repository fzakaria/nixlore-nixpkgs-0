From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] python3Packages.jupyter-collaboration: 4.4.0 -> 5.0.0
Date: Fri, 19 Jun 2026 02:57:00 +0000
Message-ID: <533165.patch.8e2c2235177b@nixpkgs.nixlore.dev>
In-Reply-To: <533165@nixpkgs.nixlore.dev>
References: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165/commits/8e2c2235177b110d80c31db13be97af7b1061734
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyterlab/jupyter-collaboration/compare/v4.4.0...v5.0.0

Changelog: https://github.com/jupyterlab/jupyter_collaboration/blob/v5.0.0/CHANGELOG.md
---
 .../python-modules/jupyter-collaboration/default.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-collaboration/default.nix b/pkgs/development/python-modules/jupyter-collaboration/default.nix
index 9664f51bec1b..ee01b55117ce 100644
--- a/pkgs/development/python-modules/jupyter-collaboration/default.nix
+++ b/pkgs/development/python-modules/jupyter-collaboration/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyter-collaboration";
-  version = "4.4.0";
+  version = "5.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jupyterlab";
     repo = "jupyter-collaboration";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6FF4KtQSIrB0LeJDNMWWpRIAxRkFMzz566WB6H5ePXs=";
+    hash = "sha256-Gho8ndF8SU1AWJUlcuw2a/kHD2zu7vH/z4QV8drDrP0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/projects/jupyter-collaboration";
@@ -61,9 +61,9 @@ buildPythonPackage (finalAttrs: {
     "-pno:cacheprovider"
   ];
 
-  preCheck = ''
-    appendToVar enabledTestPaths "$src/tests"
-  '';
+  enabledTestPaths = [
+    "../../tests"
+  ];
 
   disabledTests = [
     # Failed: Timeout (>300.0s) from pytest-timeout
