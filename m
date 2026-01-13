From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datalad: disable broken test on python 3.14
Date: Tue, 13 Jan 2026 23:57:08 +0000
Message-ID: <479872.patch.fc9a8368b4fb@nixpkgs.nixlore.dev>
In-Reply-To: <479872@nixpkgs.nixlore.dev>
References: <479872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479872/commits/fc9a8368b4fbad7c968da5b9b06b9ca3aca943eb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
index 75fce24de6c3..c6fdcc61b5f8 100644
--- a/pkgs/development/python-modules/datalad/default.nix
+++ b/pkgs/development/python-modules/datalad/default.nix
@@ -4,9 +4,9 @@
   setuptools,
   stdenv,
   fetchFromGitHub,
+  pythonAtLeast,
   installShellFiles,
   git,
-  coreutils,
   versioneer,
   # core
   platformdirs,
@@ -218,6 +218,17 @@ buildPythonPackage rec {
 
     # CommandError: 'git -c diff.ignoreSubmodules=none -c core.quotepath=false ls-files -z -m -d' failed with exitcode 128
     "test_subsuperdataset_save"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # For all: https://github.com/datalad/datalad/issues/7781
+    # AssertionError: `assert 1 == 0` (refcount error)
+    "test_GitRepo_flyweight"
+    "test_Dataset_flyweight"
+    "test_AnnexRepo_flyweight"
+    # TypeError: cannot pickle '_thread.lock' object
+    "test_popen_invocation"
+    # datalad.runner.exception.CommandError: '/python3.14 -i -u -q -']' timed out after 0.5 seconds
+    "test_asyncio_loop_noninterference1"
   ];
 
   nativeCheckInputs = [
