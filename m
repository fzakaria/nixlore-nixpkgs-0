From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.optuna: 4.9.0 -> 5.0.0
Date: Sat, 17 Oct 2026 20:34:04 +0000
Message-ID: <575385.patch.3b12caf67b4d@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385/commits/3b12caf67b4d83eea2769cd23211f02e2eee43cf
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/optuna/default.nix         | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 1d7cd86b5b56..124fcdd47975 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -44,7 +44,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "optuna";
-  version = "4.9.0";
+  version = "5.0.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -52,16 +52,16 @@ buildPythonPackage (finalAttrs: {
     owner = "optuna";
     repo = "optuna";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BoRy5LSzMl9w5KS9BW1uHUTcEj1ZyYp4nWykPgq6ckI=";
+    hash = "sha256-0x1xbljBPW8tZNS+XkLls9IuxAjEBPENsKc5ybKDpgY=";
   };
 
-  patches = [
-    # Fix test for pytest logger behavior changes
-    (fetchpatch {
-      url = "https://github.com/optuna/optuna/commit/ba57cff4a1990f3943cf250edc32d34e6ddd436d.patch";
-      hash = "sha256-SGsZcl+F62JN7LEAfmyanswl/tUZfZv4doh3lS5JSkQ=";
-    })
-  ];
+  # patches = [
+  #   # Fix test for pytest logger behavior changes
+  #   (fetchpatch {
+  #     url = "https://github.com/optuna/optuna/commit/ba57cff4a1990f3943cf250edc32d34e6ddd436d.patch";
+  #     hash = "sha256-SGsZcl+F62JN7LEAfmyanswl/tUZfZv4doh3lS5JSkQ=";
+  #   })
+  # ];
 
   build-system = [
     setuptools
@@ -150,7 +150,11 @@ buildPythonPackage (finalAttrs: {
     "test_plot_terminator_improvement"
   ];
 
-  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTestPaths = [
+    # fail in the sandbox (chroium needs system resources, choreographer async test issues)
+    "tests/visualization_tests"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
     "tests/storages_tests/journal_tests/test_combination_with_grpc.py"
     "tests/storages_tests/test_grpc.py"
