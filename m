From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/65] python3Packages.ipykernel: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:46 +0000
Message-ID: <481065.patch.ccd4c19cadd7@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/ccd4c19cadd72051057ad31520c7450a09e702cf
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipykernel/tests.nix        | 33 +++++--------------
 1 file changed, 9 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
index c1d7d1d7606b..3e4191104769 100644
--- a/pkgs/development/python-modules/ipykernel/tests.nix
+++ b/pkgs/development/python-modules/ipykernel/tests.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonOlder,
   flaky,
   ipykernel,
   ipyparallel,
@@ -45,29 +44,15 @@ buildPythonPackage {
     # traitlets.config.configurable.MultipleInstanceError: An incompatible siblin...
     "test_install_kernelspec"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin (
-    [
-      # see https://github.com/NixOS/nixpkgs/issues/76197
-      "test_subprocess_print"
-      "test_subprocess_error"
-      "test_ipython_start_kernel_no_userns"
-
-      # https://github.com/ipython/ipykernel/issues/506
-      "test_unc_paths"
-    ]
-    ++ lib.optionals (pythonOlder "3.8") [
-      # flaky test https://github.com/ipython/ipykernel/issues/485
-      "test_shutdown"
-
-      # test regression https://github.com/ipython/ipykernel/issues/486
-      "test_sys_path_profile_dir"
-      "test_save_history"
-      "test_help_output"
-      "test_write_kernel_spec"
-      "test_ipython_start_kernel_userns"
-      "ZMQDisplayPublisherTests"
-    ]
-  );
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # see https://github.com/NixOS/nixpkgs/issues/76197
+    "test_subprocess_print"
+    "test_subprocess_error"
+    "test_ipython_start_kernel_no_userns"
+
+    # https://github.com/ipython/ipykernel/issues/506
+    "test_unc_paths"
+  ];
 
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
