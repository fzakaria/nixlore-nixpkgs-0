From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.model-hosting-container-standards: 0.1.14 -> 0.1.16
Date: Sun, 08 Mar 2026 21:35:35 +0000
Message-ID: <498040.patch.f64ae4299bf1@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040/commits/f64ae4299bf15fcff7f770f03b41c030f2a48546
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/model-hosting-container-standards/default.nix b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
index 18a885e8da02..681489005748 100644
--- a/pkgs/development/python-modules/model-hosting-container-standards/default.nix
+++ b/pkgs/development/python-modules/model-hosting-container-standards/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   poetry-core,
@@ -22,18 +23,28 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "model-hosting-container-standards";
-  version = "0.1.14";
+  version = "0.1.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "model-hosting-container-standards";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3Nuus+MO3ASW7y5Bl7+04C2WvuSWG4HKNyQ+bx/uOw4=";
+    hash = "sha256-bEL2CKJ4IryacurRmSe5nGGHTMIkSegSlbDciAGL6VI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
 
+  patches = [
+    # Upstream PR: https://github.com/aws/model-hosting-container-standards/pull/63
+    (fetchpatch {
+      name = "fix-compat-with-fastapi-0.137.patch";
+      url = "https://github.com/aws/model-hosting-container-standards/commit/ce3f9590088e3194d56345074c65ae96524fb127.patch";
+      hash = "sha256-H0oxuIOoGthN+JdXQmeJ/9PRwrfhBUnVEj0ASwgtztQ=";
+      stripLen = 1;
+    })
+  ];
+
   build-system = [
     poetry-core
   ];
@@ -65,6 +76,11 @@ buildPythonPackage (finalAttrs: {
     "test_startup_retry_limit"
   ];
 
+  disabledTestPaths = [
+    # Runs `pip install`
+    "tests/integration/test_dependency_install_integration.py"
+  ];
+
   meta = {
     description = "Standardized Python framework for seamless integration between ML frameworks (TensorRT-LLM, vLLM) and Amazon SageMaker hosting";
     homepage = "https://github.com/aws/model-hosting-container-standards/tree/main/python";
