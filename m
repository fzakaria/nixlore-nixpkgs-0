From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.nipreps-versions: 1.0.4 -> 1.2.0
Date: Sun, 16 Aug 2026 20:05:53 +0000
Message-ID: <553423.patch.282959c656d2@nixpkgs.nixlore.dev>
In-Reply-To: <553423@nixpkgs.nixlore.dev>
References: <553423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553423/commits/282959c656d298d28da3c93ac7f9f55fa020487d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nipreps/version-schemes/compare/1.0.4...1.2.0
---
 .../nipreps-versions/default.nix              | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nipreps-versions/default.nix b/pkgs/development/python-modules/nipreps-versions/default.nix
index 163acc5cbfb2..8bfc005cabc2 100644
--- a/pkgs/development/python-modules/nipreps-versions/default.nix
+++ b/pkgs/development/python-modules/nipreps-versions/default.nix
@@ -2,39 +2,59 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-scm,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
   packaging,
   setuptools-scm,
+  vcs-versioning,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nipreps-versions";
-  version = "1.0.4";
+  version = "1.2.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nipreps";
     repo = "version-schemes";
-    tag = version;
-    hash = "sha256-B2wtLurzgk59kTooH51a2dewK7aEyA0dAm64Wp+tqhM=";
+    tag = finalAttrs.version;
+    hash = "sha256-SPJ4L68dFcSv1+Ytp3b3n+lr35Krq71fIlaReFux1nk=";
   };
 
-  nativeBuildInputs = [
-    flit-scm
-    setuptools-scm
+  build-system = [
+    hatch-vcs
+    hatchling
   ];
 
-  propagatedBuildInputs = [ packaging ];
+  dependencies = [
+    packaging
+    setuptools-scm
+    vcs-versioning
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "nipreps_versions" ];
 
+  disabledTests = [
+    # Rely on the current date, which is pinned to 1980 in the sandbox (`SOURCE_DATE_EPOCH`)
+    "invalid_branch_version"
+    "test_next_calver"
+  ];
+
   meta = {
     description = "Setuptools_scm plugin for nipreps version schemes";
     homepage = "https://github.com/nipreps/version-schemes";
-    changelog = "https://github.com/nipreps/version-schemes/blob/${src.rev}/CHANGES.md";
+    changelog = "https://github.com/nipreps/version-schemes/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
