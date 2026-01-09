From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.anyconfig: disable broken tests for python 3.14
Date: Fri, 09 Jan 2026 00:58:06 +0000
Message-ID: <478244.patch.eec0fb178366@nixpkgs.nixlore.dev>
In-Reply-To: <478244@nixpkgs.nixlore.dev>
References: <478244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478244/commits/eec0fb17836627df7d55144eda7d2c5487429960
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyconfig/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/anyconfig/default.nix b/pkgs/development/python-modules/anyconfig/default.nix
index 8893fbf1d7b0..3b05879eb277 100644
--- a/pkgs/development/python-modules/anyconfig/default.nix
+++ b/pkgs/development/python-modules/anyconfig/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   pytestCheckHook,
+  pythonAtLeast,
   setuptools,
 }:
 
@@ -29,6 +30,11 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # OSError: /build/anyconfig-0.12.0/tests/res/cli/no_template/10/e/10.* should exists but not
     "test_runs_for_datasets"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # Python 3.14: output format has changed
+    "test_dumps"
+    "test_dump"
   ];
 
   disabledTestPaths = [
