From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cmd2_4: turn into alias
Date: Sat, 14 Nov 2026 20:49:41 +0000
Message-ID: <588344.patch.eb1378e04cdc@nixpkgs.nixlore.dev>
In-Reply-To: <588344@nixpkgs.nixlore.dev>
References: <588344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588344/commits/eb1378e04cdce7868ce0a40db5e28aeb04c5870a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cmd2_4/default.nix         | 76 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 78 deletions(-)
 delete mode 100644 pkgs/development/python-modules/cmd2_4/default.nix

diff --git a/pkgs/development/python-modules/cmd2_4/default.nix b/pkgs/development/python-modules/cmd2_4/default.nix
deleted file mode 100644
index aaa38b88b3c5..000000000000
--- a/pkgs/development/python-modules/cmd2_4/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  glibcLocales,
-  prompt-toolkit,
-  pyperclip,
-  pytest-cov-stub,
-  pytest-mock,
-  pytestCheckHook,
-  rich,
-  rich-argparse,
-  setuptools-scm,
-  stdenv,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "cmd2";
-  version = "4.2.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "python-cmd2";
-    repo = "cmd2";
-    tag = finalAttrs.version;
-    hash = "sha256-htU0/cFg157tOWBdLwNvnHwvoXizJUIBcp2jgzFqQrQ=";
-  };
-
-  pythonRelaxDeps = [ "prompt-toolkit" ];
-
-  build-system = [ setuptools-scm ];
-
-  dependencies = [
-    prompt-toolkit
-    pyperclip
-    rich
-    rich-argparse
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    glibcLocales
-    pytestCheckHook
-    pytest-cov-stub
-    pytest-mock
-  ];
-
-  disabledTests = [
-    # Don't require an editor just to be able to discover it
-    "test_find_editor_not_specified"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # does not work under darwin sandbox
-    "test_history_file_bad_compression"
-    "test_history_file_bad_json"
-    "test_path_completion_complete_user"
-  ];
-
-  pythonImportsCheck = [ "cmd2" ];
-
-  passthru = {
-    # bulk updater uses wrong tag
-    skipBulkUpdate = true;
-  };
-
-  meta = {
-    description = "Enhancements for standard library's cmd module";
-    homepage = "https://github.com/python-cmd2/cmd2";
-    changelog = "https://github.com/python-cmd2/cmd2/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ teto ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d3a261560350..ef0e4f5878b9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -174,6 +174,7 @@ mapAliases {
   cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
   claripy = throw "'claripy' has been merged into 'angr'"; # Added 2026-09-27
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
+  cmd2_4 = cmd2; # added 2026-11-14
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
   command_runner = throw "'command_runner' has been renamed to/replaced by 'command-runner'"; # Converted to throw 2025-10-29
   commitizen = throw "commitizen has been promoted to a top-level attribute name: `pkgs.commitizen`"; # added 2025-09-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d097bd269e65..bfe230bc9774 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3375,8 +3375,6 @@ self: super: with self; {
 
   cmd2_3 = callPackage ../development/python-modules/cmd2_3 { };
 
-  cmd2_4 = callPackage ../development/python-modules/cmd2_4 { };
-
   cmdline = callPackage ../development/python-modules/cmdline { };
 
   cmdstanpy = callPackage ../development/python-modules/cmdstanpy { };
