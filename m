From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.niaarm: 0.13.4 -> 0.4.7
Date: Mon, 20 Jul 2026 13:32:48 +0000
Message-ID: <543852.patch.4a1be451c39b@nixpkgs.nixlore.dev>
In-Reply-To: <543852@nixpkgs.nixlore.dev>
References: <543852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543852/commits/4a1be451c39b64aa36b5fdaa8b7fe221e88c95ac
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/niaarm/default.nix         | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/niaarm/default.nix b/pkgs/development/python-modules/niaarm/default.nix
index 541553419422..1212cb3dbf34 100644
--- a/pkgs/development/python-modules/niaarm/default.nix
+++ b/pkgs/development/python-modules/niaarm/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  uv-build,
 
   # dependencies
   niapy,
@@ -19,26 +19,32 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "niaarm";
   # nixpkgs-update: no auto update
-  version = "0.13.4";
+  version = "0.4.7";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "firefly-cpp";
     repo = "NiaARM";
-    tag = version;
-    hash = "sha256-524rJ5b9e0U1rqu1iCGMA3Tgnn9bO4biCC1FMoGNqms=";
+    tag = finalAttrs.version;
+    hash = "sha256-uDoYyG5O7U/c/ypmlb7bZhVdBq8EZIi7AGunskQGmlY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.17,<0.10.0" "uv_build"
+  '';
+
   pythonRelaxDeps = [
     "numpy"
     "plotly"
     "scikit-learn"
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ uv-build ];
 
   dependencies = [
     niapy
@@ -57,6 +63,10 @@ buildPythonPackage rec {
   disabledTests = [
     # Test requires extra nltk data dependency
     "test_text_mining"
+
+    # _vec was only set via private/deperecated API _get_vector
+    # https://github.com/matplotlib/matplotlib/blob/6db3896c8e9476c0289c6b9742caae4adeade549/doc/api/prev_api_changes/api_changes_3.10.0/deprecations.rst?plain=1#L31
+    "test_hill_slopes"
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -67,8 +77,8 @@ buildPythonPackage rec {
     description = "Minimalistic framework for Numerical Association Rule Mining";
     mainProgram = "niaarm";
     homepage = "https://github.com/firefly-cpp/NiaARM";
-    changelog = "https://github.com/firefly-cpp/NiaARM/releases/tag/${src.tag}";
+    changelog = "https://github.com/firefly-cpp/NiaARM/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ firefly-cpp ];
   };
-}
+})
