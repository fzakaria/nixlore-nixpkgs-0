From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pandantic: cleanup, relax deps
Date: Sat, 11 Jul 2026 21:43:07 +0000
Message-ID: <540866.patch.b802a72e4042@nixpkgs.nixlore.dev>
In-Reply-To: <540866@nixpkgs.nixlore.dev>
References: <540866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540866/commits/b802a72e4042335e3c43314bed36e8fe3be93900
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pandantic/default.nix      | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pandantic/default.nix b/pkgs/development/python-modules/pandantic/default.nix
index f8e920322460..26e8c28c555a 100644
--- a/pkgs/development/python-modules/pandantic/default.nix
+++ b/pkgs/development/python-modules/pandantic/default.nix
@@ -2,28 +2,45 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
   multiprocess,
-  pandas-stubs,
   pandas,
-  poetry-core,
+  pandas-stubs,
   pydantic,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pandantic";
   version = "1.0.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "wesselhuising";
     repo = "pandantic";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-lqd4aQiBMbATFMdftKQeTlqQ3MGrxm2shb7qil+84iA=";
   };
 
+  # Upstream forgot to bump the version in `pyproject.toml` for the 1.0.1 release
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "pandas"
+    "pandas-stubs"
+  ];
   dependencies = [
     multiprocess
     pandas
@@ -31,15 +48,15 @@ buildPythonPackage rec {
     pydantic
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
   pythonImportsCheck = [ "pandantic" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     description = "Module to enriche the Pydantic BaseModel class";
     homepage = "https://github.com/wesselhuising/pandantic";
-    changelog = "https://github.com/wesselhuising/pandantic/releases/tag/${src.tag}";
+    changelog = "https://github.com/wesselhuising/pandantic/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
