From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pydantic-core: use finalAttrs
Date: Mon, 23 Nov 2026 02:46:29 +0000
Message-ID: <591947.patch.2359c52eca42@nixpkgs.nixlore.dev>
In-Reply-To: <591947@nixpkgs.nixlore.dev>
References: <591947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591947/commits/2359c52eca42a921b5ded467f84a577d5edc530c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c19f5686e94c7570cda5c4b45db86ce75df54242)
---
 .../python-modules/pydantic-core/default.nix  | 105 +++++++++---------
 1 file changed, 51 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index 2729528e6407..29d670670dc2 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -17,67 +17,64 @@
   typing-inspection,
 }:
 
-let
-  pydantic-core = buildPythonPackage rec {
-    pname = "pydantic-core";
-    version = "2.50.5";
-    pyproject = true;
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-core";
+  version = "2.50.5";
+  pyproject = true;
 
-    src = fetchFromGitHub {
-      owner = "pydantic";
-      repo = "pydantic";
-      tag = "core-v${version}";
-      hash = "sha256-RZ70cbRbA+fNAgzZdEQbklTICmvvtz0oD53ZqUCQPzg=";
-    };
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "pydantic";
+    tag = "core-v${finalAttrs.version}";
+    hash = "sha256-RZ70cbRbA+fNAgzZdEQbklTICmvvtz0oD53ZqUCQPzg=";
+  };
 
-    sourceRoot = "${src.name}/pydantic-core";
+  sourceRoot = "${finalAttrs.src.name}/pydantic-core";
 
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      inherit
-        pname
-        version
-        src
-        sourceRoot
-        ;
-      hash = "sha256-D1oZbsjTEh6f4Quo9bBEz5WtB4L+zeQPxxqDkC8w5Vc=";
-    };
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    hash = "sha256-D1oZbsjTEh6f4Quo9bBEz5WtB4L+zeQPxxqDkC8w5Vc=";
+  };
 
-    nativeBuildInputs = [
-      rustPlatform.cargoSetupHook
-      rustPlatform.maturinBuildHook
-    ];
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
 
-    dependencies = [ typing-extensions ];
+  dependencies = [ typing-extensions ];
 
-    pythonImportsCheck = [ "pydantic_core" ];
+  pythonImportsCheck = [ "pydantic_core" ];
 
-    # escape infinite recursion with pydantic via inline-snapshot
-    doCheck = false;
-    passthru = {
-      # bulk updater uses wrong tag
-      skipBulkUpdate = true;
-      tests.pytest = pydantic-core.overridePythonAttrs { doCheck = true; };
-    };
+  # escape infinite recursion with pydantic via inline-snapshot
+  doCheck = false;
+  passthru = {
+    # bulk updater uses wrong tag
+    skipBulkUpdate = true;
+    tests.pytest = finalAttrs.overrideAttrs { doInstallCheck = true; };
+  };
 
-    nativeCheckInputs = [
-      pytestCheckHook
-      hypothesis
-      inline-snapshot
-      pytest-timeout
-      dirty-equals
-      pytest-benchmark
-      pytest-examples
-      pytest-mock
-      pytest-run-parallel
-      typing-inspection
-    ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+    inline-snapshot
+    pytest-timeout
+    dirty-equals
+    pytest-benchmark
+    pytest-examples
+    pytest-mock
+    pytest-run-parallel
+    typing-inspection
+  ];
 
-    meta = {
-      description = "Core validation logic for pydantic written in rust";
-      homepage = "https://github.com/pydantic/pydantic/tree/main/pydantic-core";
-      license = lib.licenses.mit;
-      inherit (pydantic.meta) maintainers;
-    };
+  meta = {
+    description = "Core validation logic for pydantic written in rust";
+    homepage = "https://github.com/pydantic/pydantic/tree/main/pydantic-core";
+    license = lib.licenses.mit;
+    inherit (pydantic.meta) maintainers;
   };
-in
-pydantic-core
+})
