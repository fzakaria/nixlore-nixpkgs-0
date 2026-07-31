From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlflow: 3.14.0 -> 3.15.0
Date: Fri, 31 Jul 2026 11:08:04 +0000
Message-ID: <547715.patch.548acede9f46@nixpkgs.nixlore.dev>
In-Reply-To: <547715@nixpkgs.nixlore.dev>
References: <547715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547715/commits/548acede9f4664fafa91dc58cb757c260163577d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mlflow/mlflow/blob/v3.15.0/CHANGELOG.md
---
 .../python-modules/mlflow-skinny/default.nix          | 11 +++++++++--
 .../python-modules/mlflow-tracing/default.nix         | 11 +++++++++--
 pkgs/development/python-modules/mlflow/default.nix    |  9 ++++-----
 3 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow-skinny/default.nix b/pkgs/development/python-modules/mlflow-skinny/default.nix
index 1dd062ab67ac..d419e6d19347 100644
--- a/pkgs/development/python-modules/mlflow-skinny/default.nix
+++ b/pkgs/development/python-modules/mlflow-skinny/default.nix
@@ -39,10 +39,17 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mlflow";
     repo = "mlflow";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-e11ZncpvThb1Nt6OH+O6Do74N3dphxBiK/HIeLQMxAw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GVa/O2nT0vJS6NG00NMGpyX+3Z+bbOarNe0ZZqCQrH8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "setuptools<=82.0.1" \
+        "setuptools"
+  '';
+
   sourceRoot = "${finalAttrs.src.name}/libs/skinny";
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/mlflow-tracing/default.nix b/pkgs/development/python-modules/mlflow-tracing/default.nix
index f819fae05c66..d61bce302f3c 100644
--- a/pkgs/development/python-modules/mlflow-tracing/default.nix
+++ b/pkgs/development/python-modules/mlflow-tracing/default.nix
@@ -26,10 +26,17 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mlflow";
     repo = "mlflow";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-e11ZncpvThb1Nt6OH+O6Do74N3dphxBiK/HIeLQMxAw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GVa/O2nT0vJS6NG00NMGpyX+3Z+bbOarNe0ZZqCQrH8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "setuptools<=82.0.1" \
+        "setuptools"
+  '';
+
   sourceRoot = "${finalAttrs.src.name}/libs/tracing";
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 8f204d225b39..b22f1c4589cf 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mlflow";
-  version = "3.14.0";
+  version = "3.15.0";
   format = "wheel";
   __structuredAttrs = true;
 
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-2/d/fNtbXA7Fm0ZxxhcwsbkUtN/3ookuJnpUfLVFT1Y=";
+    hash = "sha256-OuVMf5GmuYrpNgqu2psx63kwVxwmkEkae1UMhPeVpwk=";
   };
 
   # Nix-wrapped python populates sys.path via NIX_PYTHONPATH/site hooks,
@@ -50,10 +50,9 @@ buildPythonPackage (finalAttrs: {
     patch -p1 -d "$out/lib/python"*/site-packages < ${./subprocess-pythonpath.patch}
   '';
 
-  # 3.14.0 dependency check fails with pandas >= 3.0. But the code changes required are minimal
-  # (strings are now `str` instead of `numpy.object`.)
   pythonRelaxDeps = [
-    "cryptography"
+    # 3.14.0 dependency check fails with pandas >= 3.0. But the code changes required are minimal
+    # (strings are now `str` instead of `numpy.object`.)
     "pandas"
   ];
 
