From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umap: switch to finalAttrs, add strictDeps and structuredAttrs, add umapDeps to fix eval
Date: Mon, 08 Jun 2026 17:15:32 +0000
Message-ID: <529600.patch.1d6bde6467fb@nixpkgs.nixlore.dev>
In-Reply-To: <529600@nixpkgs.nixlore.dev>
References: <529600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529600/commits/1d6bde6467fb618121ff41599d6126ea6cb1e1a5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini Pro 3.1 Pro
---
 pkgs/by-name/um/umap/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
index c2fbcb080b6b..c69854bd196f 100644
--- a/pkgs/by-name/um/umap/package.nix
+++ b/pkgs/by-name/um/umap/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   writeShellScript,
   makeWrapper,
-  umap,
   postgresql,
   postgresqlTestHook,
   playwright-driver,
@@ -16,16 +15,20 @@ let
       django = prev.django_5.override { withGdal = true; };
     };
   };
+
 in
-python.pkgs.buildPythonApplication rec {
+python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "umap";
   version = "3.7.3";
   pyproject = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "umap-project";
     repo = "umap";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-rM1o83/udkqiVD0nSiAjNVAzriJr2ztvSXh45wxmYzU=";
   };
 
@@ -69,7 +72,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   passthru = {
-    pythonPath = "${umap}/${python.sitePackages}:${python.pkgs.makePythonPath dependencies}";
+    pythonPath = "${finalAttrs.finalPackage}/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}";
   };
 
   nativeBuildInputs = [
@@ -78,6 +81,7 @@ python.pkgs.buildPythonApplication rec {
 
   postInstall =
     let
+      pythonPath = python.pkgs.makePythonPath finalAttrs.passthru.dependencies;
       start_script = writeShellScript "umap-serve" ''
         ${lib.getExe python3.pkgs.uvicorn} "$@" umap.asgi:application;
       '';
@@ -85,7 +89,7 @@ python.pkgs.buildPythonApplication rec {
     ''
       makeWrapper ${start_script} $out/bin/umap-serve \
         --prefix PYTHONPATH : "$out/${python.sitePackages}" \
-        --prefix PYTHONPATH : "${python.pkgs.makePythonPath dependencies}";
+        --prefix PYTHONPATH : "${pythonPath}"
     '';
 
   nativeCheckInputs =
@@ -139,4 +143,4 @@ python.pkgs.buildPythonApplication rec {
     ];
     mainProgram = "umap";
   };
-}
+})
