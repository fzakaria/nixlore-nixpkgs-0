From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.jsonpatch: 1.33 -> 1.42
Date: Tue, 17 Nov 2026 09:43:06 +0000
Message-ID: <589427.patch.53cb9def445b@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/53cb9def445b33bec02cb653b93b8be6aca8b0f3
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonpatch/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpatch/default.nix b/pkgs/development/python-modules/jsonpatch/default.nix
index 1713cd5fb864..795143017af0 100644
--- a/pkgs/development/python-modules/jsonpatch/default.nix
+++ b/pkgs/development/python-modules/jsonpatch/default.nix
@@ -5,11 +5,12 @@
   jsonpointer,
   pytestCheckHook,
   setuptools,
+  simplejson,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "jsonpatch";
-  version = "1.33";
+  version = "1.42";
 
   pyproject = true;
 
@@ -17,14 +18,17 @@ buildPythonPackage (finalAttrs: {
     owner = "stefankoegl";
     repo = "python-json-patch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JHBB64LExzHQVoFF2xcsqGlNWX/YeEBa1M/TmfeQLWI=";
+    hash = "sha256-VMRxdemWx9SeGhAWIe+YVAA6wfnJZ4in6l28428Q6aI=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ jsonpointer ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    simplejson
+  ];
 
   pythonImportsCheck = [ "jsonpatch" ];
 
