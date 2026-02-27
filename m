From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.devpi-common: remove unnecessary dependencies
Date: Fri, 27 Feb 2026 19:15:39 +0000
Message-ID: <494912.patch.e6fb1ec7df04@nixpkgs.nixlore.dev>
In-Reply-To: <494912@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912/commits/e6fb1ec7df04d8c6eb73b1b9adc15bd27b9a2274
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/devpi-common/default.nix   | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-common/default.nix b/pkgs/development/python-modules/devpi-common/default.nix
index 9612d04024aa..a6f22ae981bb 100644
--- a/pkgs/development/python-modules/devpi-common/default.nix
+++ b/pkgs/development/python-modules/devpi-common/default.nix
@@ -2,14 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   lazy,
-  packaging-legacy,
-  pytestCheckHook,
   requests,
-  setuptools-changelog-shortener,
-  setuptools,
   tomli,
-  nix-update-script,
+
+  # tests
+  packaging-legacy,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -24,26 +28,30 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-YFY2iLnORzFxnfGYU2kCpJL8CZi+lALIkL1bRpfd4NE=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_changelog_shortener",' ""
+  '';
+
   sourceRoot = "${finalAttrs.src.name}/common";
 
   build-system = [
     setuptools
-    setuptools-changelog-shortener
   ];
 
   dependencies = [
     lazy
-    packaging-legacy
     requests
     tomli
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    packaging-legacy
+  ];
 
   pythonImportsCheck = [ "devpi_common" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     homepage = "https://github.com/devpi/devpi";
     description = "Utilities jointly used by devpi-server and devpi-client";
