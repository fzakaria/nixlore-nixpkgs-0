From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pipdeptree: 3.1.1 -> 4.2.8
Date: Sat, 17 Oct 2026 14:06:16 +0000
Message-ID: <575276.patch.a3b78035c709@nixpkgs.nixlore.dev>
In-Reply-To: <575276@nixpkgs.nixlore.dev>
References: <575276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575276/commits/a3b78035c70905d29536f06c6405e377e97c3fd8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
* https://github.com/tox-dev/pipdeptree/releases/tag/4.0.0
* https://github.com/tox-dev/pipdeptree/releases/tag/4.1.0
* https://github.com/tox-dev/pipdeptree/blob/4.2.8/docs/changelog.rst

Assisted-by: gpt-6.1-sol (high, codex)
---
 .../python-modules/pipdeptree/default.nix     | 82 +++++++++++--------
 1 file changed, 48 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index e9eb3d6bee24..3162503ae58d 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -1,67 +1,81 @@
 {
   lib,
   buildPythonPackage,
+  cargo,
   fetchFromGitHub,
-  graphviz,
-  hatchling,
-  hatch-vcs,
-  packaging,
-  pip-requirements-parser,
+  gitMinimal,
+  graphviz-nox,
+  meson,
+  meson-python,
+  nab,
+  nab-index,
+  nab-project,
+  ninja,
   pytestCheckHook,
-  pytest-mock,
-  pytest-subprocess,
-  rich,
-  virtualenv,
+  rustc,
+  rustPlatform,
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pipdeptree";
-  version = "3.1.1";
+  version = "4.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "pipdeptree";
     tag = finalAttrs.version;
-    hash = "sha256-EDpKJBDb3CkTMfiLyYMakbm5riIHsf+49yM99uQDPT8=";
+    hash = "sha256-dGldvDMJr0NPzzChpe+BRgHsqokavyCTTYCoaW45ZlQ=";
   };
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-zVul1ZQisqSamgk/C8gu9WD73MU6czpcD9T6fuHXuYI=";
+  };
+
+  postPatch = ''
+    patchShebangs tools
+
+    substituteInPlace pyproject.toml \
+      --replace-fail "meson-python>=0.22.1" meson-python
+  '';
+
+  nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
+  ];
+
   build-system = [
-    hatchling
-    hatch-vcs
+    meson
+    meson-python
+    ninja
   ];
 
-  dependencies = [ packaging ];
+  dontUseMesonConfigure = true;
 
-  optional-dependencies = {
-    graphviz = [ graphviz ];
-    index = [
-      # nab-index # Unstable + not packaged yet
-      # nab-python # Same
-      pip-requirements-parser
-    ];
-    rich = [ rich ];
-  };
+  env.PIPDEPTREE_VERSION = finalAttrs.version;
+
+  dependencies = [
+    nab
+    nab-index
+    nab-project
+  ];
 
   nativeCheckInputs = [
-    pytest-mock
-    pytest-subprocess
+    gitMinimal
+    graphviz-nox
     pytestCheckHook
-    virtualenv
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+    versionCheckHook
+  ];
 
   pythonImportsCheck = [ "pipdeptree" ];
 
-  disabledTests = [
-    # Don't run console tests
-    "test_console"
-  ];
-
   meta = {
     description = "Command line utility to show dependency tree of packages";
     homepage = "https://github.com/tox-dev/pipdeptree";
-    changelog = "https://github.com/tox-dev/pipdeptree/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/tox-dev/pipdeptree/blob/${finalAttrs.src.rev}/docs/changelog.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       charlesbaynham
