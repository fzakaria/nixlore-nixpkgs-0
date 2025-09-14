From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] commitizen: remove from python3Packages
Date: Sun, 14 Sep 2025 17:48:18 +0000
Message-ID: <442960.patch.1254586fce41@nixpkgs.nixlore.dev>
In-Reply-To: <442960@nixpkgs.nixlore.dev>
References: <442960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442960/commits/1254586fce41a52047700b8bf35a67074ecffb07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not provide a Python API.
---
 pkgs/by-name/co/commitizen/package.nix        | 117 +++++++++++++++
 .../python-modules/commitizen/default.nix     | 136 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 5 files changed, 118 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/co/commitizen/package.nix
 delete mode 100644 pkgs/development/python-modules/commitizen/default.nix

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
new file mode 100644
index 000000000000..70594cfb5193
--- /dev/null
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  commitizen,
+  fetchFromGitHub,
+  gitMinimal,
+  stdenv,
+  installShellFiles,
+  nix-update-script,
+  python3Packages,
+  testers,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "commitizen";
+  version = "4.8.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "commitizen-tools";
+    repo = "commitizen";
+    tag = "v${version}";
+    hash = "sha256-ukmLvv1/Ez04UhwXcb5QYiVWXCV7LvYd13Go6ASxsxI=";
+  };
+
+  pythonRelaxDeps = [
+    "argcomplete"
+    "decli"
+    "termcolor"
+  ];
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    charset-normalizer
+    colorama
+    decli
+    importlib-metadata
+    jinja2
+    packaging
+    pyyaml
+    questionary
+    termcolor
+    tomlkit
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ]
+  ++ (with python3Packages; [
+    argcomplete
+    deprecated
+    py
+    pytest-freezer
+    pytest-mock
+    pytest-regressions
+    pytest7CheckHook
+  ]);
+
+  pythonImportsCheck = [ "commitizen" ];
+
+  # The tests require a functional git installation
+  # which requires a valid HOME directory.
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+
+    git config --global user.name "Nix Builder"
+    git config --global user.email "nix-builder@nixos.org"
+    git init .
+  '';
+
+  # NB: These tests require complex GnuPG setup
+  disabledTests = [
+    "test_bump_minor_increment_signed"
+    "test_bump_minor_increment_signed_config_file"
+    "test_bump_on_git_with_hooks_no_verify_enabled"
+    "test_bump_on_git_with_hooks_no_verify_disabled"
+    "test_bump_pre_commit_changelog"
+    "test_bump_pre_commit_changelog_fails_always"
+    "test_get_commits_with_signature"
+    # fatal: not a git repository (or any of the parent directories): .git
+    "test_commitizen_debug_excepthook"
+  ];
+
+  postInstall =
+    let
+      register-python-argcomplete = lib.getExe' python3Packages.argcomplete "register-python-argcomplete";
+    in
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd cz \
+        --bash <(${register-python-argcomplete} --shell bash $out/bin/cz) \
+        --zsh <(${register-python-argcomplete} --shell zsh $out/bin/cz) \
+        --fish <(${register-python-argcomplete} --shell fish $out/bin/cz)
+    '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = commitizen;
+      command = "cz version";
+    };
+  };
+
+  meta = with lib; {
+    description = "Tool to create committing rules for projects, auto bump versions, and generate changelogs";
+    homepage = "https://github.com/commitizen-tools/commitizen";
+    changelog = "https://github.com/commitizen-tools/commitizen/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    mainProgram = "cz";
+    maintainers = with maintainers; [
+      lovesegfault
+      anthonyroussel
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
deleted file mode 100644
index 1337a6add589..000000000000
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{
-  lib,
-  commitizen,
-  fetchFromGitHub,
-  buildPythonPackage,
-  gitMinimal,
-  pythonOlder,
-  stdenv,
-  installShellFiles,
-  poetry-core,
-  nix-update-script,
-  testers,
-  argcomplete,
-  charset-normalizer,
-  colorama,
-  decli,
-  importlib-metadata,
-  jinja2,
-  packaging,
-  pyyaml,
-  questionary,
-  termcolor,
-  tomlkit,
-  py,
-  pytest-freezer,
-  pytest-mock,
-  pytest-regressions,
-  pytest7CheckHook,
-  deprecated,
-}:
-
-buildPythonPackage rec {
-  pname = "commitizen";
-  version = "4.8.3";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "commitizen-tools";
-    repo = "commitizen";
-    tag = "v${version}";
-    hash = "sha256-ukmLvv1/Ez04UhwXcb5QYiVWXCV7LvYd13Go6ASxsxI=";
-  };
-
-  pythonRelaxDeps = [
-    "argcomplete"
-    "decli"
-    "termcolor"
-  ];
-
-  build-system = [ poetry-core ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  dependencies = [
-    argcomplete
-    charset-normalizer
-    colorama
-    decli
-    importlib-metadata
-    jinja2
-    packaging
-    pyyaml
-    questionary
-    termcolor
-    tomlkit
-  ];
-
-  nativeCheckInputs = [
-    argcomplete
-    deprecated
-    gitMinimal
-    py
-    pytest-freezer
-    pytest-mock
-    pytest-regressions
-    pytest7CheckHook
-  ];
-
-  pythonImportsCheck = [ "commitizen" ];
-
-  # The tests require a functional git installation
-  # which requires a valid HOME directory.
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-
-    git config --global user.name "Nix Builder"
-    git config --global user.email "nix-builder@nixos.org"
-    git init .
-  '';
-
-  # NB: These tests require complex GnuPG setup
-  disabledTests = [
-    "test_bump_minor_increment_signed"
-    "test_bump_minor_increment_signed_config_file"
-    "test_bump_on_git_with_hooks_no_verify_enabled"
-    "test_bump_on_git_with_hooks_no_verify_disabled"
-    "test_bump_pre_commit_changelog"
-    "test_bump_pre_commit_changelog_fails_always"
-    "test_get_commits_with_signature"
-    # fatal: not a git repository (or any of the parent directories): .git
-    "test_commitizen_debug_excepthook"
-  ];
-
-  postInstall =
-    let
-      register-python-argcomplete = lib.getExe' argcomplete "register-python-argcomplete";
-    in
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd cz \
-        --bash <(${register-python-argcomplete} --shell bash $out/bin/cz) \
-        --zsh <(${register-python-argcomplete} --shell zsh $out/bin/cz) \
-        --fish <(${register-python-argcomplete} --shell fish $out/bin/cz)
-    '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = commitizen;
-      command = "cz version";
-    };
-  };
-
-  meta = with lib; {
-    description = "Tool to create committing rules for projects, auto bump versions, and generate changelogs";
-    homepage = "https://github.com/commitizen-tools/commitizen";
-    changelog = "https://github.com/commitizen-tools/commitizen/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    mainProgram = "cz";
-    maintainers = with maintainers; [
-      lovesegfault
-      anthonyroussel
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e7cd627f9e0..68703a4069e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1919,8 +1919,6 @@ with pkgs;
     extraPackages = [ ffmpeg ];
   };
 
-  commitizen = with python3Packages; toPythonApplication commitizen;
-
   compactor = callPackage ../applications/networking/compactor {
     protobuf = protobuf_21;
   };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f7fdd98b5baf..f080601af58f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -160,6 +160,7 @@ mapAliases ({
   codespell = throw "codespell has been promoted to a top-level attribute name: `pkgs.codespell`"; # Added 2022-10-02
   ColanderAlchemy = colanderalchemy; # added 2023-02-19
   command_runner = command-runner; # added 2024-03-06
+  commitizen = throw "commitizen has been promoted to a top-level attribute name: `pkgs.commitizen`"; # added 2025-09-14
   CommonMark = commonmark; # added 2023-02-1
   ConfigArgParse = configargparse; # added 2021-03-18
   configshell = configshell-fb; # added 2025-03-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e8d639a9658..54036bc65da1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2895,8 +2895,6 @@ self: super: with self; {
 
   commentjson = callPackage ../development/python-modules/commentjson { };
 
-  commitizen = callPackage ../development/python-modules/commitizen { };
-
   commoncode = callPackage ../development/python-modules/commoncode { };
 
   commonmark = callPackage ../development/python-modules/commonmark { };
