From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.librouteros: 4.1.1 -> 4.2.2
Date: Wed, 07 Oct 2026 16:29:33 +0000
Message-ID: <571402.patch.2d4d2a04c037@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/2d4d2a04c0372b2bd226cd7a14ad738210383d1b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luqasz/librouteros/blob/4.2.2/CHANGELOG.rst
---
 .../python-modules/librouteros/default.nix    | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/librouteros/default.nix b/pkgs/development/python-modules/librouteros/default.nix
index 1c0eee697fbc..e5e9cd4f2453 100644
--- a/pkgs/development/python-modules/librouteros/default.nix
+++ b/pkgs/development/python-modules/librouteros/default.nix
@@ -6,23 +6,28 @@
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
-  uv-build,
   stamina,
+  uv-build,
   toml,
 }:
 
 buildPythonPackage rec {
   pname = "librouteros";
-  version = "4.1.1";
+  version = "4.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "luqasz";
     repo = "librouteros";
     tag = version;
-    hash = "sha256-iqpaHSA+1AuN+VBfDfpxSjl5/g24yjbPmZd+dG32izQ=";
+    hash = "sha256-PbRnHsZSSbr7dkVb3F+1CB5TH30wgoGGXEcRBVjuN5Y=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build==0.12.*" uv_build
+  '';
+
   build-system = [ uv-build ];
 
   dependencies = [ toml ];
@@ -35,15 +40,8 @@ buildPythonPackage rec {
     stamina
   ];
 
-  disabledTests = [
-    # Disable tests which require QEMU to run
-    "test_login"
-    "test_long_word"
-    "test_query"
-    "test_add_then_remove"
-    "test_add_then_update"
-    "test_generator_ditch"
-  ];
+  # Disable tests which require QEMU to run
+  enabledTestPaths = [ "tests/unit" ];
 
   pythonImportsCheck = [ "librouteros" ];
 
