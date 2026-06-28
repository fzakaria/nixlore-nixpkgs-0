From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyp: cleanup
Date: Sun, 28 Jun 2026 15:46:51 +0000
Message-ID: <536343.patch.80b0785e2e55@nixpkgs.nixlore.dev>
In-Reply-To: <536343@nixpkgs.nixlore.dev>
References: <536343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536343/commits/80b0785e2e55f663e057e7b719613687f2ca6acb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyp/package.nix | 75 +++++++++++++++------------------
 1 file changed, 35 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/py/pyp/package.nix b/pkgs/by-name/py/pyp/package.nix
index 0822f93a9d43..6d0a126f84c1 100644
--- a/pkgs/by-name/py/pyp/package.nix
+++ b/pkgs/by-name/py/pyp/package.nix
@@ -10,49 +10,44 @@
   versionCheckHook,
 }:
 
-let
-  finalAttrs = {
-    pname = "pyp";
-    version = "1.3.0";
-
-    src = fetchFromGitHub {
-      owner = "hauntsaninja";
-      repo = "pyp";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-u9yxjYNQrtYtFtUh5tTJ1mGmGB+Ry+FRupli8RzRu3c=";
-    };
-
-    pyproject = true;
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pyp";
+  version = "1.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hauntsaninja";
+    repo = "pyp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u9yxjYNQrtYtFtUh5tTJ1mGmGB+Ry+FRupli8RzRu3c=";
+  };
 
-    build-system = with python3Packages; [
-      flit-core
+  build-system = with python3Packages; [
+    flit-core
+  ];
+
+  nativeCheckInputs =
+    (with python3Packages; [
+      pytestCheckHook
+    ])
+    ++ [
+      addBinToPathHook
+      bc
+      jq
+      versionCheckHook
     ];
 
-    nativeCheckInputs =
-      (with python3Packages; [
-        pytestCheckHook
-      ])
-      ++ [
-        addBinToPathHook
-        bc
-        jq
-        versionCheckHook
-      ];
+  pythonImportsCheck = [ "pyp" ];
 
-    pythonImportsCheck = [
-      "pyp"
+  meta = {
+    homepage = "https://github.com/hauntsaninja/pyp";
+    description = "Easily run Python at the shell";
+    changelog = "https://github.com/hauntsaninja/pyp/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [ mit ];
+    mainProgram = "pyp";
+    maintainers = with lib.maintainers; [
+      rmcgibbo
     ];
-
-    meta = {
-      homepage = "https://github.com/hauntsaninja/pyp";
-      description = "Easily run Python at the shell";
-      changelog = "https://github.com/hauntsaninja/pyp/blob/${finalAttrs.version}/CHANGELOG.md";
-      license = with lib.licenses; [ mit ];
-      mainProgram = "pyp";
-      maintainers = with lib.maintainers; [
-        rmcgibbo
-      ];
-    };
   };
-in
-python3Packages.buildPythonPackage finalAttrs
+})
