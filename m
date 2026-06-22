From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.periodiq: remove outdated, add changelog
Date: Mon, 22 Jun 2026 12:13:51 +0000
Message-ID: <534234.patch.0387c6579fc9@nixpkgs.nixlore.dev>
In-Reply-To: <534234@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234/commits/0387c6579fc92db79c3942c3c7aff4d28de9662c
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/periodiq/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/periodiq/default.nix b/pkgs/development/python-modules/periodiq/default.nix
index b50fb2c7b1b6..acfb45f4b12b 100644
--- a/pkgs/development/python-modules/periodiq/default.nix
+++ b/pkgs/development/python-modules/periodiq/default.nix
@@ -5,13 +5,12 @@
   uv-build,
   dramatiq,
   pendulum,
-  setuptools,
   pytest-mock,
   pytestCheckHook,
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "periodiq";
   version = "0.14.0";
   pyproject = true;
@@ -19,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "bersace";
     repo = "periodiq";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-XYQ0cR0gdiX7GePqpMDG/Ml0CK+SBcNbsNB99FZ/D3I=";
   };
 
@@ -28,7 +27,6 @@ buildPythonPackage rec {
   dependencies = [
     dramatiq
     pendulum
-    setuptools
   ];
 
   nativeCheckInputs = [
@@ -37,15 +35,14 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
-  enabledTestPaths = [ "tests/unit" ];
-
   pythonImportsCheck = [ "periodiq" ];
 
   meta = {
     description = "Simple Scheduler for Dramatiq Task Queue";
     mainProgram = "periodiq";
     homepage = "https://gitlab.com/bersace/periodiq";
+    changelog = "https://gitlab.com/bersace/periodiq/-/blob/${finalAttrs.src.tag}/CHANGELOG.md?ref_type=tags";
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ traxys ];
   };
-}
+})
