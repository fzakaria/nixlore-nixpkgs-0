From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] python3Packages.openccu-loom-types: drop
Date: Sun, 06 Sep 2026 01:29:08 +0000
Message-ID: <560380.patch.600cc9b62ee0@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/600cc9b62ee0e4be4d241743cf1311d3eff3c9f1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openccu-loom-types/default.nix            | 43 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/openccu-loom-types/default.nix

diff --git a/pkgs/development/python-modules/openccu-loom-types/default.nix b/pkgs/development/python-modules/openccu-loom-types/default.nix
deleted file mode 100644
index 87d2c5f4e39d..000000000000
--- a/pkgs/development/python-modules/openccu-loom-types/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  buildPythonPackage,
-  datamodel-code-generator,
-  fetchFromGitHub,
-  lib,
-  pydantic,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "openccu-loom-types";
-  version = "0.5.5";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "SukramJ";
-    repo = "openccu-loom-types";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-zA/yLUwnmu4hmdWK1OuZ77mTnaM1p8ZEqSl41dN2a+w=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pydantic
-  ];
-
-  pythonImportsCheck = [ "openccu_loom_types" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  meta = {
-    changelog = "https://github.com/SukramJ/openccu-loom-types/blob/${finalAttrs.src.tag}/changelog.md";
-    description = "Generated Pydantic / enum types for the openccu-loom REST + WebSocket contract";
-    homepage = "https://github.com/SukramJ/openccu-loom-types";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.dotlambda ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fac78031fbdb..5d9f3c74bbfa 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -461,6 +461,7 @@ mapAliases {
   openai-triton-cuda = throw "'openai-triton-cuda' has been renamed to/replaced by 'triton-cuda'"; # Converted to throw 2025-10-29
   openai-triton-no-cuda = throw "'openai-triton-no-cuda' has been renamed to/replaced by 'triton-no-cuda'"; # Converted to throw 2025-10-29
   openbabel-bindings = openbabel; # added 2025-09-17
+  openccu-loom-types = throw "'openccu-loom-types' was removed because its content now ships inside 'openccu-loom-client'"; # added 2026-09-06
   opsdroid_get_image_size = throw "'opsdroid_get_image_size' has been renamed to/replaced by 'opsdroid-get-image-size'"; # Converted to throw 2025-10-29
   orange3 = throw "'orange3' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
   orange-canvas-core = throw "'orange-canvas-core' has been removed as it was unmaintained and unused outside orange3"; # Added 2026-02-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..60e1093774ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12505,8 +12505,6 @@ self: super: with self; {
 
   openccu-loom-client = callPackage ../development/python-modules/openccu-loom-client { };
 
-  openccu-loom-types = callPackage ../development/python-modules/openccu-loom-types { };
-
   opencensus = callPackage ../development/python-modules/opencensus { };
 
   opencensus-context = callPackage ../development/python-modules/opencensus-context { };
