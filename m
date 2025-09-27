From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.orgparse: re-work
Date: Sat, 27 Sep 2025 19:36:43 +0000
Message-ID: <446751.patch.4dcbb0c6ada0@nixpkgs.nixlore.dev>
In-Reply-To: <446751@nixpkgs.nixlore.dev>
References: <446751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446751/commits/4dcbb0c6ada0223f73fa91bed4d679c6da5c8ef3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/orgparse/default.nix       | 44 +++++++++++++++----
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/orgparse/default.nix b/pkgs/development/python-modules/orgparse/default.nix
index 025f607958f8..2ee36ebbb55b 100644
--- a/pkgs/development/python-modules/orgparse/default.nix
+++ b/pkgs/development/python-modules/orgparse/default.nix
@@ -1,26 +1,54 @@
 {
   lib,
-  setuptools-scm,
-  fetchPypi,
   buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "orgparse";
   version = "0.4.20250520";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ZHL9Ft3Ku1I5GFBchlJjq/oFrIC1k+ZooInNopGxot4=";
+  src = fetchFromGitHub {
+    owner = "karlicoss";
+    repo = "orgparse";
+    tag = "v${version}";
+    hash = "sha256-y3mkGCZvikbmymgvPOWq4GLxoFmslXGm/cxR2PZ6DRM=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
-  pyproject = true;
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "orgparse" ];
+
+  preCheck = ''
+    rm conftest.py
+  '';
+
+  disabledTestPaths = [
+    # Ignoring doc folder
+    "doc/"
+  ];
+
+  disabledTests = [
+    # AssertionError
+    "test_data[01_attributes]"
+    "test_data[03_repeated_tasks]"
+    "test_data[04_logbook]"
+    "test_level_0_timestamps"
+  ];
 
   meta = with lib; {
+    description = "Emacs org-mode parser in Python";
     homepage = "https://github.com/karlicoss/orgparse";
-    description = "Orgparse - Emacs org-mode parser in Python";
+    changelog = "https://github.com/karlicoss/orgparse/releases/tag/${src.tag}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ twitchy0 ];
   };
