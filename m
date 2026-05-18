From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotframework-tidy: disable tests broken by click 8.3.x flag_value regression
Date: Mon, 18 May 2026 10:17:20 +0000
Message-ID: <521512.patch.20f8c2d5502b@nixpkgs.nixlore.dev>
In-Reply-To: <521512@nixpkgs.nixlore.dev>
References: <521512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521512/commits/20f8c2d5502bacf255e5c1241bde9e7fd030fa7b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/robotframework-tidy/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ro/robotframework-tidy/package.nix b/pkgs/by-name/ro/robotframework-tidy/package.nix
index a7a0cdecc061..4396be5b2c42 100644
--- a/pkgs/by-name/ro/robotframework-tidy/package.nix
+++ b/pkgs/by-name/ro/robotframework-tidy/package.nix
@@ -33,6 +33,21 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
+  # click 8.3.x regression breaks `--list` / `--generate-config` optional-value flags (pallets/click#3130)
+  disabledTestPaths = [
+    "tests/utest/test_cli.py::TestCli::test_list_transformers[4---list]"
+    "tests/utest/test_cli.py::TestCli::test_list_transformers[4--l]"
+    "tests/utest/test_cli.py::TestCli::test_list_transformers[5---list]"
+    "tests/utest/test_cli.py::TestCli::test_list_transformers[5--l]"
+    "tests/utest/test_cli.py::TestCli::test_list_transformers[None---list]"
+    "tests/utest/test_cli.py::TestCli::test_list_transformers[None--l]"
+    "tests/utest/test_cli.py::TestCli::test_list_no_config"
+    "tests/utest/test_cli.py::TestGenerateConfig::test_generate_default_config"
+    "tests/utest/test_cli.py::TestGenerateConfig::test_generate_config_ignore_existing_config"
+    "tests/utest/test_cli.py::TestGenerateConfig::test_generate_config_with_cli_config"
+    "tests/utest/test_cli.py::TestGenerateConfig::test_missing_dependency"
+  ];
+
   meta = {
     description = "Code autoformatter for Robot Framework";
     homepage = "https://robotidy.readthedocs.io";
