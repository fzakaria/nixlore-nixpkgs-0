From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] clickable: Use class names in disabledTests
Date: Tue, 27 Jan 2026 00:49:29 +0000
Message-ID: <484245.patch.6a914e21e333@nixpkgs.nixlore.dev>
In-Reply-To: <484245@nixpkgs.nixlore.dev>
References: <484245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484245/commits/6a914e21e333a9fd1e60a4b1de0da7c513b9b54c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__structuredAttrs = true` now lets us build sub-expressions in disabledTests
(which was necessary for skipping only one test that uses /tmp).

We can make the test skipping more explicit now by including the class name, and excluding
test functions that reuse the same name.

In the case of the TestTemplates tests, we were disabling all of them, so just disable the class in general.

test_init_cmake_project_* are covered by test_init_cmake_project being disabled. I was unaware that disabledTests
only looks for substrings, not complete matches.
---
 pkgs/by-name/cl/clickable/package.nix | 48 +++++++++++----------------
 1 file changed, 19 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
index 9b8b9f6a837d..012cbfc3fd31 100644
--- a/pkgs/by-name/cl/clickable/package.nix
+++ b/pkgs/by-name/cl/clickable/package.nix
@@ -41,37 +41,27 @@ python3Packages.buildPythonApplication rec {
     which
   ];
 
-  disabledTests =
-    [
-      # Require running docker daemon
-      "test_cpp_plugin"
-      "test_godot_plugin"
-      "test_html"
-      "test_python"
-      "test_qml_only"
-      "test_rust"
+  disabledTests = [
+    # Requires running docker daemon
+    "TestTemplates"
 
-      # Expects /tmp to exist and not be a symlink
-      # https://gitlab.com/clickable/clickable/-/issues/479
-      "TestReviewCommand and test_run and not test_run_with_path_arg"
-    ]
-    # Tests do not work on non-amd64 platforms
-    ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
-      # hardcode amd64
-      "test_arch"
-      "test_restricted_arch"
+    # Expects /tmp to exist and not be a symlink
+    # https://gitlab.com/clickable/clickable/-/issues/479
+    "TestReviewCommand and test_run and not test_run_with_path_arg"
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
+    # hardcode amd64
+    "TestArchitectures and test_arch and not test_arch_agnostic"
+    "TestArchitectures and test_restricted_arch and not test_restricted_arch_env"
 
-      # no -ide images on arm64
-      # https://gitlab.com/clickable/clickable/-/issues/478
-      "test_command_overrided"
-      "test_init_cmake_project"
-      "test_init_cmake_project_exe_as_var"
-      "test_init_cmake_project_no_exe"
-      "test_init_cmake_project_no_to_prompt"
-      "test_initialize_qtcreator_conf"
-      "test_project_pre_configured"
-      "test_recurse_replace"
-    ];
+    # no -ide images on non-x86_64
+    # https://gitlab.com/clickable/clickable/-/issues/478
+    "TestIdeQtCreatorCommand and test_command_overrided"
+    "TestIdeQtCreatorCommand and test_init_cmake_project"
+    "TestIdeQtCreatorCommand and test_initialize_qtcreator_conf"
+    "TestIdeQtCreatorCommand and test_project_pre_configured"
+    "TestIdeQtCreatorCommand and test_recurse_replace"
+  ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
