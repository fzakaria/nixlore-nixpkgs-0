From: "Jannik" <jannik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.cmd2_3: init at 3.5.1
Date: Mon, 26 Oct 2026 07:33:02 +0000
Message-ID: <579111.patch.efd20a9f76e3@nixpkgs.nixlore.dev>
In-Reply-To: <579111@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111/commits/efd20a9f76e36b414ca580371030b991d32a4c7b
X-GitHub-Login: jeyemwey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been split off from the cmd2 package since that has breaking changes
that break other packages (i.e. pythonPackages.pysim). See discussion on
GitHub [1].

[1]: https://github.com/NixOS/nixpkgs/pull/445219#issuecomment-6397708218
---
 .../python-modules/cmd2_3/default.nix         | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/cmd2_3/default.nix

diff --git a/pkgs/development/python-modules/cmd2_3/default.nix b/pkgs/development/python-modules/cmd2_3/default.nix
new file mode 100644
index 000000000000..479d67578368
--- /dev/null
+++ b/pkgs/development/python-modules/cmd2_3/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  glibcLocales,
+  gnureadline,
+  pyperclip,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+  rich-argparse,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cmd2";
+  version = "3.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-cmd2";
+    repo = "cmd2";
+    tag = finalAttrs.version;
+    hash = "sha256-dntUbxlMVlss6TN8IhEaWcANqiqWgqxT35bGY7cWjcE=";
+  };
+
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
+    pyperclip
+    rich-argparse
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin gnureadline;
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
+    # Don't require vim for tests, it causes lots of rebuilds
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
index 28a20f8109d3..9a350171ee30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3365,6 +3365,8 @@ self: super: with self; {
 
   cmd2-ext-test = callPackage ../development/python-modules/cmd2-ext-test { };
 
+  cmd2_3 = callPackage ../development/python-modules/cmd2_3 { };
+
   cmd2_4 = callPackage ../development/python-modules/cmd2_4 { };
 
   cmdline = callPackage ../development/python-modules/cmdline { };
