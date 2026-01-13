From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] tbump: modernize
Date: Tue, 13 Jan 2026 13:29:39 +0000
Message-ID: <479685.patch.5f9a288b7aed@nixpkgs.nixlore.dev>
In-Reply-To: <479685@nixpkgs.nixlore.dev>
References: <479685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479685/commits/5f9a288b7aed9e039e64919068fb7e4d1cbdeb92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable tests
---
 pkgs/by-name/tb/tbump/package.nix | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tb/tbump/package.nix b/pkgs/by-name/tb/tbump/package.nix
index 820f4b5b3138..7f70ee535ddd 100644
--- a/pkgs/by-name/tb/tbump/package.nix
+++ b/pkgs/by-name/tb/tbump/package.nix
@@ -1,19 +1,22 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
+  gitMinimal,
+  gitSetupHook,
   python3Packages,
+  writableTmpDirAsHomeHook,
 }:
-python3Packages.buildPythonApplication rec {
+
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tbump";
   version = "6.11.0";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "tbump";
-    hash = "sha256-OF5xDu3wqKb/lZzx6fPP0XyHNhcTL8DsX2Ka8MNVyHA=";
+  src = fetchFromGitHub {
+    owner = "your-tools";
+    repo = "tbump";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+H4C4q+/QlYFgz9hvDZhKtREpa8yN1xLx99odSI3WlY=";
   };
 
   pythonRelaxDeps = [ "tomlkit" ];
@@ -29,11 +32,20 @@ python3Packages.buildPythonApplication rec {
     cli-ui
   ];
 
+  nativeCheckInputs = with python3Packages; [
+    gitMinimal
+    gitSetupHook
+    pytest-mock
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
   meta = {
     description = "Bump software releases";
     homepage = "https://github.com/your-tools/tbump";
+    changelog = "https://github.com/your-tools/tbump/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     mainProgram = "tbump";
     maintainers = with lib.maintainers; [ slashformotion ];
   };
-}
+})
