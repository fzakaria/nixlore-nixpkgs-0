From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pipdeptree: 4.2.9 -> 4.2.14
Date: Mon, 16 Nov 2026 22:27:30 +0000
Message-ID: <589208.patch.83226cfc9739@nixpkgs.nixlore.dev>
In-Reply-To: <589208@nixpkgs.nixlore.dev>
References: <589208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589208/commits/83226cfc9739b3c50bdea0eb443211ae7e4c9ace
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tox-dev/pipdeptree/blob/refs/tags/4.2.14/docs/changelog.rst
---
 .../python-modules/pipdeptree/default.nix     | 31 +++++++++++++++----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index 696a288291ab..26b36386d0c0 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -5,52 +5,70 @@
   fetchFromGitHub,
   gitMinimal,
   graphviz-nox,
-  meson,
+  hatch-fancy-pypi-readme,
   meson-python,
-  nab,
+  meson,
   nab-index,
   nab-project,
+  nab,
   ninja,
+  patchelf,
+  pytest-mock,
   pytestCheckHook,
+  python-sbom,
   rustc,
   rustPlatform,
+  scikit-build-core,
+  setuptools-scm,
+  stdenvNoCC,
   versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pipdeptree";
-  version = "4.2.9";
+  version = "4.2.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "pipdeptree";
     tag = finalAttrs.version;
-    hash = "sha256-PHuwLe0ITPWaA06SYC7tZ1jcbPEMCIMCfAEUWsET5Fc=";
+    hash = "sha256-kneg+woQFZt1wqTvF/DEqd7OXLZ5vUk2QA0MXUKolEI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5EqZBM+Gv47cCrwbl6oPNgP43zNcsvrtRnEVFu/WbRk=";
+    hash = "sha256-iLeSUqvGf0MsrpQOV52p3uqN9TlW0g71LIxBEqEU8zg=";
   };
 
+  # We remove patchelf from the pyproject.toml because we don't package the
+  # python package (which just contains the executable).
+  # We provide the executable in nativeBuildInputs below.
   postPatch = ''
     patchShebangs tools
 
     substituteInPlace pyproject.toml \
-      --replace-fail "meson-python>=0.22.1" meson-python
+      --replace-fail "meson-python>=0.22.1" "meson-python" \
+      --replace-fail "\"patchelf>=0.11; sys_platform=='linux'\"," ""
   '';
 
   nativeBuildInputs = [
     cargo
     rustc
     rustPlatform.cargoSetupHook
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    patchelf
   ];
 
   build-system = [
+    hatch-fancy-pypi-readme
     meson
     meson-python
     ninja
+    python-sbom
+    scikit-build-core
+    setuptools-scm
   ];
 
   dontUseMesonConfigure = true;
@@ -66,6 +84,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     gitMinimal
     graphviz-nox
+    pytest-mock
     pytestCheckHook
     versionCheckHook
   ];
