From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.anthropic: 0.109.1 -> 1.6.0
Date: Wed, 16 Sep 2026 22:39:15 +0000
Message-ID: <564043.patch.77ec6772c07e@nixpkgs.nixlore.dev>
In-Reply-To: <564043@nixpkgs.nixlore.dev>
References: <564043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564043/commits/77ec6772c07ec9017f8e695992364fae34357b6b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anthropic/default.nix      | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index 0520d55d610d..4e34e56ac593 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -12,7 +12,7 @@
   anyio,
   distro,
   docstring-parser,
-  httpx,
+  httpx2,
   jiter,
   pydantic,
   sniffio,
@@ -25,7 +25,7 @@
   aiohttp,
   httpx-aiohttp,
 
-  # test
+  # tests
   dirty-equals,
   http-snapshot,
   inline-snapshot,
@@ -34,11 +34,12 @@
   pytest-xdist,
   pytestCheckHook,
   respx,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "anthropic";
-  version = "0.109.1";
+  version = "1.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -46,7 +47,7 @@ buildPythonPackage (finalAttrs: {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H+blENPgkKhoGPJmAtdszFsJDkAzgprlDso0o2fhwz8=";
+    hash = "sha256-q3g+bqgMJuDtR9TETrDXWp/SyyeAdPWnnJxbL4FuFdM=";
   };
 
   postPatch = ''
@@ -63,7 +64,7 @@ buildPythonPackage (finalAttrs: {
     anyio
     distro
     docstring-parser
-    httpx
+    httpx2
     jiter
     pydantic
     sniffio
@@ -92,7 +93,10 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     respx
   ]
-  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "anthropic" ];
 
@@ -111,6 +115,13 @@ buildPythonPackage (finalAttrs: {
     # Hangs
     # https://github.com/anthropics/anthropic-sdk-python/issues/1008
     "test_get_platform"
+
+    # Fail in the sandbox:
+    #   AssertionError: Regex pattern did not match.
+    #     Expected regex: "outside the session's working directory and its other permitted directories"
+    #     Actual message: "path '/nix/var/nix/builds/nix-53257-3010075771/pytest-of-_nixbld1/pytest-0/popen-gw2/test_resolve_path_symlink_out_0/mount/leak': permission denied"
+    "test_resolve_path_absolute_inside_workdir"
+    "test_resolve_path_symlink_out_of_allowed_root_is_rejected"
   ];
 
   disabledTestPaths = [
