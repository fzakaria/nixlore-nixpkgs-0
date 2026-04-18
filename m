From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] exo: 1.0.69 -> 1.0.70
Date: Sat, 18 Apr 2026 18:19:47 +0000
Message-ID: <511199.patch.f803141a64c3@nixpkgs.nixlore.dev>
In-Reply-To: <511199@nixpkgs.nixlore.dev>
References: <511199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511199/commits/f803141a64c364c160e6c0b87ca60c85da9637eb
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exo-explore/exo/compare/v1.0.69...v1.0.70

Changelog: https://github.com/exo-explore/exo/releases/tag/v1.0.70
---
 pkgs/by-name/ex/exo/package.nix | 53 +++++----------------------------
 1 file changed, 7 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 2e867e5377b8..81c826cb4ac9 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  python3,
+  python3Packages,
   replaceVars,
   macmon,
 
@@ -18,56 +18,15 @@
   nix-update-script,
 }:
 let
-  version = "1.0.69";
+  version = "1.0.70";
   src = fetchFromGitHub {
     name = "exo";
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-xHEvjztTSDMwfxdNt16Yo/hX1Fhpwz/zF7mnQsIOteY=";
+    hash = "sha256-ytxP5x8PyAPVne2c6OIvhdCuF68zffxypXSTlDAFnro=";
   };
 
-  python = python3.override {
-    packageOverrides = _final: prev: {
-      # https://github.com/exo-explore/exo/blob/v1.0.69/pyproject.toml#L63
-      mlx = prev.mlx.overridePythonAttrs (old: {
-        version = "custom";
-
-        src = fetchFromGitHub {
-          owner = "rltakashige";
-          repo = "mlx-jaccl-fix-small-recv";
-          rev = "address-rdma-gpu-locks";
-          hash = "sha256-GosFIWxIB48Egb1MqJrR3xhsUsQeWdRk5rV93USY6wQ=";
-        };
-
-        # mlx.meta.changelog fails to evaluate as it depends on mlx.src.tag which is not defined in
-        # this override
-        meta = old.meta // {
-          changelog = "";
-        };
-      });
-
-      # https://github.com/exo-explore/exo/blob/v1.0.69/pyproject.toml#L64
-      mlx-lm = prev.mlx-lm.overridePythonAttrs (old: {
-        version = "custom";
-
-        src = fetchFromGitHub {
-          owner = "rltakashige";
-          repo = "mlx-lm";
-          rev = "leo/fix-deepseek-v32-indexer";
-          hash = "sha256-sRMykX0hd15VF8tdO5MCjuVxkQvpjeluaS8U+wQvP4Q=";
-        };
-
-        # mlx-lm.meta.changelog fails to evaluate as it depends on mlx-lm.src.tag which is not
-        # defined in this override
-        meta = old.meta // {
-          changelog = "";
-        };
-      });
-    };
-  };
-  python3Packages = python.pkgs;
-
   pyo3-bindings = python3Packages.buildPythonPackage (finalAttrs: {
     pname = "exo-pyo3-bindings";
     inherit version src;
@@ -107,7 +66,7 @@ let
         sourceRoot
         ;
       fetcherVersion = 3;
-      hash = "sha256-eMmzWwsebwvrpNLqs+4iyiPsDFvwRlk+LaiKQ0SZmt8=";
+      hash = "sha256-gBWJP0dF2zDEWLYxfKYQSn9O5hVRkcviDv9oP267pQQ=";
     };
   });
 in
@@ -171,6 +130,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mflux
       mlx
       mlx-lm
+      mlx-vlm
       msgspec
       nvidia-ml-py
       openai
@@ -196,7 +156,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # 'resources' are not getting copied to the installation directory, so we do it manually
   # FileNotFoundError: Unable to locate resources. Did you clone the repo properly?
   postInstall = ''
-    cp -r resources $out/${python.sitePackages}/exo/
+    cp -r resources $out/${python3Packages.python.sitePackages}/exo/
   '';
 
   pythonImportsCheck = [
@@ -225,6 +185,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_both_formats_produce_identical_tool_calls"
     "test_format_a_yields_tool_call"
     "test_format_b_yields_tool_call"
+    "test_thinking_then_text_counts_reasoning_tokens"
     "test_thinking_then_tool_call"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
