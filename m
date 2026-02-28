From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.templateflow: cleanup, fix
Date: Sat, 28 Feb 2026 20:29:42 +0000
Message-ID: <495298.patch.2e4652d29c0e@nixpkgs.nixlore.dev>
In-Reply-To: <495298@nixpkgs.nixlore.dev>
References: <495298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495298/commits/2e4652d29c0e0c6758d812c1d6ff5cffacefe7b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/templateflow/default.nix   | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/templateflow/default.nix b/pkgs/development/python-modules/templateflow/default.nix
index 46f042389249..66c9b53f47ee 100644
--- a/pkgs/development/python-modules/templateflow/default.nix
+++ b/pkgs/development/python-modules/templateflow/default.nix
@@ -2,16 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools-scm,
-  hatchling,
+
+  # build-system
   hatch-vcs,
+  hatchling,
+  setuptools-scm,
+
+  writableTmpDirAsHomeHook,
+
+  # dependenices
   nipreps-versions,
+  platformdirs,
   pybids,
   requests,
   tqdm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "templateflow";
   version = "25.1.1";
   pyproject = true;
@@ -19,18 +26,23 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "templateflow";
     repo = "python-client";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-QkscrnSURUnZp+42dtVK++EHbHklmWRixpDRhNhHM50=";
   };
 
   build-system = [
-    setuptools-scm
-    hatchling
     hatch-vcs
+    hatchling
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
   ];
 
   dependencies = [
     nipreps-versions
+    platformdirs
     pybids
     requests
     tqdm
@@ -38,17 +50,13 @@ buildPythonPackage rec {
 
   doCheck = false; # most tests try to download data
 
-  postFixup = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "templateflow" ];
 
   meta = {
     homepage = "https://templateflow.org/python-client";
     description = "Python API to query TemplateFlow via pyBIDS";
-    changelog = "https://github.com/templateflow/python-client/releases/tag/${src.tag}";
+    changelog = "https://github.com/templateflow/python-client/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
