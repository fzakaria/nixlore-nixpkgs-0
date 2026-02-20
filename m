From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3.pkgs.zarr: disable accurately the failing uv test
Date: Fri, 20 Feb 2026 14:07:35 +0000
Message-ID: <492477.patch.c9406b32fcfd@nixpkgs.nixlore.dev>
In-Reply-To: <492477@nixpkgs.nixlore.dev>
References: <492477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492477/commits/c9406b32fcfde835c1d62bb4ff1ea2c1357b4010
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zarr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index d54f63433b3f..f019a0156ddf 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
 
   disabledTestPaths = [
     # requires uv and then fails at setting up python envs
-    "tests/test_examples.py"
+    "tests/test_examples.py::test_scripts_can_run[script_path0]"
   ];
 
   pythonImportsCheck = [ "zarr" ];
