From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/37] python3Packages.omnikinverter: 1.0.0 -> 2.0.0
Date: Fri, 16 Oct 2026 21:02:06 +0000
Message-ID: <574983.patch.623c47544954@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/623c475449545258f8e85617d222bbdbe857448d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klaasnicolaas/python-omnikinverter/compare/v1.0.0...v2.0.0

Changelog: https://github.com/klaasnicolaas/python-omnikinverter/releases/tag/v2.0.0
---
 .../python-modules/omnikinverter/default.nix  | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/omnikinverter/default.nix b/pkgs/development/python-modules/omnikinverter/default.nix
index 128509699079..a8b2a1554f4a 100644
--- a/pkgs/development/python-modules/omnikinverter/default.nix
+++ b/pkgs/development/python-modules/omnikinverter/default.nix
@@ -4,36 +4,41 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  syrupy,
+  uv-build,
   yarl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "omnikinverter";
-  version = "1.0.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-omnikinverter";
-    tag = "v${version}";
-    hash = "sha256-W9VeRhsCXLLgOgvJcNNCGNmPvakPtKHAtwQAGtYJbcY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kx/9WnSJR7GuZiOKYq/4L0Jb1Mg1E47zlJuURNgvY9M=";
   };
 
   __darwinAllowLocalNetworking = true;
 
   postPatch = ''
-    # Upstream doesn't set a version for the pyproject.toml
     substituteInPlace pyproject.toml \
-      --replace "0.0.0" "${version}"
+      --replace-fail 'uv_build>=0.12.13,<0.13' uv_build
   '';
 
-  nativeBuildInputs = [ poetry-core ];
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [ uv-build ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     yarl
   ];
@@ -43,6 +48,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
+    syrupy
   ];
 
   pythonImportsCheck = [ "omnikinverter" ];
@@ -50,8 +56,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module for the Omnik Inverter";
     homepage = "https://github.com/klaasnicolaas/python-omnikinverter";
-    changelog = "https://github.com/klaasnicolaas/python-omnikinverter/releases/tag/v${version}";
+    changelog = "https://github.com/klaasnicolaas/python-omnikinverter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
