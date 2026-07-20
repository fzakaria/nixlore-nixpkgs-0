From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.niapy: 2.6.1 -> 2.7.0
Date: Mon, 20 Jul 2026 13:32:47 +0000
Message-ID: <543852.patch.5680c01dbb3f@nixpkgs.nixlore.dev>
In-Reply-To: <543852@nixpkgs.nixlore.dev>
References: <543852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543852/commits/5680c01dbb3f972d3c797afee41f3d6122c49fc3
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/niapy/default.nix          | 26 ++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/niapy/default.nix b/pkgs/development/python-modules/niapy/default.nix
index 2d17315de54b..b30e55d4c323 100644
--- a/pkgs/development/python-modules/niapy/default.nix
+++ b/pkgs/development/python-modules/niapy/default.nix
@@ -6,24 +6,30 @@
   numpy,
   openpyxl,
   pandas,
-  poetry-core,
+  uv-build,
   pytestCheckHook,
   pytest-xdist,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "niapy";
-  version = "2.6.1";
+  version = "2.7.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NiaOrg";
     repo = "NiaPy";
-    tag = "v${version}";
-    hash = "sha256-5Cxxug/FyucU+MkWXMtH43AembfZ/kj5r8nId5664z8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+5pixT0oWdRlpsi4t3/7iPThfmEcBkUN2FO8dAawtd4=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.17,<0.10.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
 
   dependencies = [
     matplotlib
@@ -32,10 +38,6 @@ buildPythonPackage rec {
     pandas
   ];
 
-  pythonRelaxDeps = [
-    "numpy"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
@@ -46,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Micro framework for building nature-inspired algorithms";
     homepage = "https://niapy.org/";
-    changelog = "https://github.com/NiaOrg/NiaPy/releases/tag/${src.tag}";
+    changelog = "https://github.com/NiaOrg/NiaPy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
