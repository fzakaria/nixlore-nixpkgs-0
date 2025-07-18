From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiqc: use pyproject = true, clean up
Date: Fri, 18 Jul 2025 20:18:28 +0000
Message-ID: <426478.patch.5e557facc913@nixpkgs.nixlore.dev>
In-Reply-To: <426478@nixpkgs.nixlore.dev>
References: <426478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426478/commits/5e557facc913fa12c365c94f3f262a12a6b8a5fc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiqc/package.nix | 65 +++++++++++++----------------
 1 file changed, 30 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
index ad401e888e09..54e6dd7c8301 100644
--- a/pkgs/by-name/mu/multiqc/package.nix
+++ b/pkgs/by-name/mu/multiqc/package.nix
@@ -8,28 +8,27 @@
   addBinToPathHook,
 }:
 
+let
+  test-data = fetchFromGitHub {
+    name = "test-data";
+    owner = "MultiQC";
+    repo = "test-data";
+    rev = "d775b73c106d48726653f2fd02e473b7acbd93d8";
+    hash = "sha256-uxBpMx22gWJmnbF9tVuVIdYdiqUh7n51swzu5hnfZQ0=";
+  };
+in
 python3Packages.buildPythonApplication rec {
   pname = "multiqc";
   version = "1.29";
-  format = "setuptools";
+  pyproject = true;
 
-  # Two data sources. One for the code, another for the test data
-  srcs = [
-    (fetchFromGitHub {
-      name = "multiqc";
-      owner = "MultiQC";
-      repo = "MultiQC";
-      tag = "v${version}";
-      hash = "sha256-KKLdDNf889lEbCyNpJFZoE8rNO50CRzNP4hKpKHRAcE=";
-    })
-    (fetchFromGitHub {
-      owner = "MultiQC";
-      repo = "test-data";
-      rev = "d775b73c106d48726653f2fd02e473b7acbd93d8";
-      hash = "sha256-uxBpMx22gWJmnbF9tVuVIdYdiqUh7n51swzu5hnfZQ0=";
-      name = "test-data";
-    })
-  ];
+  src = fetchFromGitHub {
+    name = "multiqc";
+    owner = "MultiQC";
+    repo = "MultiQC";
+    tag = "v${version}";
+    hash = "sha256-KKLdDNf889lEbCyNpJFZoE8rNO50CRzNP4hKpKHRAcE=";
+  };
 
   # Multiqc cannot remove temporary directories in some case.
   # Default is 10 retries, lower it to 2
@@ -40,20 +39,19 @@ python3Packages.buildPythonApplication rec {
         "max_retries: int = 2,"
   '';
 
-  sourceRoot = "multiqc";
+  build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
+    boto3
     click
     humanize
     importlib-metadata
     jinja2
     kaleido
     markdown
-    natsort
     numpy
     packaging
     requests
-    polars
     pillow
     plotly
     pyyaml
@@ -65,7 +63,11 @@ python3Packages.buildPythonApplication rec {
     typeguard
     tqdm
     python-dotenv
+    natsort
+    tiktoken
     jsonschema
+    polars
+    pyarrow
   ];
 
   optional-dependencies = {
@@ -73,7 +75,7 @@ python3Packages.buildPythonApplication rec {
       pre-commit-hooks
       pdoc3
       pytest
-      pytest-cov-stub
+      pytest-cov
       pytest-xdist
       syrupy
       pygithub
@@ -87,26 +89,19 @@ python3Packages.buildPythonApplication rec {
     ];
   };
 
-  # Some tests run subprocess.run() with "multiqc"
   preCheck = ''
-    chmod -R u+w ../test-data
-    ln -s ../test-data .
+    ln -s ${test-data} ./test-data
   '';
 
-  # Some tests run subprocess.run() with "ps"
   nativeCheckInputs =
-    with python3Packages;
-    [
-      procps
-      pytest-cov
+    (with python3Packages; [
       pytest-xdist
       pytestCheckHook
-      syrupy
-      pygithub
-      versionCheckHook
-    ]
+    ])
     ++ [
-      addBinToPathHook
+      addBinToPathHook # Some tests run subprocess.run() with "multiqc"
+      procps # Some tests run subprocess.run() with "ps"
+      versionCheckHook
     ];
 
   versionCheckProgramArg = "--version";
