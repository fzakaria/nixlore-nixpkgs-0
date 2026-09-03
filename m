From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.cmd2_4: init at 4.2.4
Date: Thu, 03 Sep 2026 03:22:06 +0000
Message-ID: <559362.patch.946dd8eee3bd@nixpkgs.nixlore.dev>
In-Reply-To: <559362@nixpkgs.nixlore.dev>
References: <559362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559362/commits/946dd8eee3bdf83ee38d6f2ed28338d481d90fec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cliff/default.nix          |  4 +-
 .../python-modules/cmd2_4/default.nix         | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 73 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/cmd2_4/default.nix

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index 94ae6a736f9c..9a89c7de4724 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   autopage,
-  cmd2,
+  cmd2_4,
   openstackdocstheme,
   pbr,
   prettytable,
@@ -33,7 +33,7 @@ buildPythonPackage rec {
 
   dependencies = [
     autopage
-    cmd2
+    cmd2_4
     prettytable
     pyyaml
     stevedore
diff --git a/pkgs/development/python-modules/cmd2_4/default.nix b/pkgs/development/python-modules/cmd2_4/default.nix
new file mode 100644
index 000000000000..51bb8b9ba3f8
--- /dev/null
+++ b/pkgs/development/python-modules/cmd2_4/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  glibcLocales,
+  prompt-toolkit,
+  pyperclip,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+  rich,
+  rich-argparse,
+  setuptools-scm,
+  stdenv,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cmd2";
+  version = "4.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-cmd2";
+    repo = "cmd2";
+    tag = finalAttrs.version;
+    hash = "sha256-htU0/cFg157tOWBdLwNvnHwvoXizJUIBcp2jgzFqQrQ=";
+  };
+
+  pythonRelaxDeps = [ "prompt-toolkit" ];
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    prompt-toolkit
+    pyperclip
+    rich
+    rich-argparse
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    glibcLocales
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-mock
+  ];
+
+  disabledTests = [
+    # Don't require an editor just to be able to discover it
+    "test_find_editor_not_specified"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # does not work under darwin sandbox
+    "test_history_file_bad_compression"
+    "test_history_file_bad_json"
+    "test_path_completion_complete_user"
+  ];
+
+  pythonImportsCheck = [ "cmd2" ];
+
+  meta = {
+    description = "Enhancements for standard library's cmd module";
+    homepage = "https://github.com/python-cmd2/cmd2";
+    changelog = "https://github.com/python-cmd2/cmd2/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ teto ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 624cbb6d9c27..d8532ce2e7fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3307,6 +3307,8 @@ self: super: with self; {
 
   cmd2-ext-test = callPackage ../development/python-modules/cmd2-ext-test { };
 
+  cmd2_4 = callPackage ../development/python-modules/cmd2_4 { };
+
   cmdline = callPackage ../development/python-modules/cmdline { };
 
   cmdstanpy = callPackage ../development/python-modules/cmdstanpy { };
