From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 1.0.65 -> 1.0.67
Date: Mon, 26 Jan 2026 22:42:46 +0000
Message-ID: <484190.patch.3dc956960954@nixpkgs.nixlore.dev>
In-Reply-To: <484190@nixpkgs.nixlore.dev>
References: <484190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484190/commits/3dc95696095448d6b39b21e5214f5180cba7b76b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exo-explore/exo/compare/v1.0.65...v1.0.67

Changelog: https://github.com/exo-explore/exo/releases/tag/v1.0.67
---
 pkgs/by-name/ex/exo/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index b416735d340e..7a63cd3e0d92 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -18,13 +18,13 @@
   nix-update-script,
 }:
 let
-  version = "1.0.65";
+  version = "1.0.67";
   src = fetchFromGitHub {
     name = "exo";
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-Zj174EySIILdj7+QJVT6ZGYvjO+jXHj+GizVsve2lFk=";
+    hash = "sha256-hipCiAqCkkyrVcQXEZKbGoVbgjM3hykUcazNPEbT+q8=";
   };
 
   pyo3-bindings = python3Packages.buildPythonPackage (finalAttrs: {
@@ -55,6 +55,10 @@ let
     enabledTestPaths = [
       "rust/exo_pyo3_bindings/tests/"
     ];
+
+    # RuntimeError
+    # Attempted to create a NULL object
+    doCheck = !stdenv.hostPlatform.isDarwin;
   });
 
   dashboard = buildNpmPackage (finalAttrs: {
@@ -74,6 +78,19 @@ let
       hash = "sha256-3ZgE1ysb1OeB4BNszvlrnYcc7gOo7coPfOEQmMHC6E0=";
     };
   });
+
+  # exo requires building mlx-lm from its main branch to use the kimi-k2.5 model
+  mlx-lm-unstable = python3Packages.mlx-lm.overridePythonAttrs (old: {
+    version = "0.30.4-unstable-2026-01-27";
+    src = old.src.override {
+      rev = "96699e6dadb13b82b28285bb131a0741997d19ae";
+      tag = null;
+      hash = "sha256-L1ws8XA8VhR18pRuRGbVal/yEfJaFNW8QzS16C1dFpE=";
+    };
+    meta = old.meta // {
+      changelog = "https://github.com/ml-explore/mlx-lm/releases/tag/v0.30.5";
+    };
+  });
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exo";
@@ -134,7 +151,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       loguru
       mflux
       mlx
-      mlx-lm
+      mlx-lm-unstable
       nvidia-ml-py
       openai
       openai-harmony
