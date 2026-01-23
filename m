From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] python3Packages.datalad: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:46 +0000
Message-ID: <482889.patch.e7ea9a1c75a4@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/e7ea9a1c75a4f482e20022eecd3d9c5ba12b0acf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datalad/package.nix           |   5 +
 pkgs/by-name/da/datalad/unwrapped.nix         | 191 ++++++++++++++++++
 .../python-modules/datalad/default.nix        | 191 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/python-packages.nix            |   2 +-
 5 files changed, 197 insertions(+), 194 deletions(-)
 create mode 100644 pkgs/by-name/da/datalad/package.nix
 create mode 100644 pkgs/by-name/da/datalad/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/datalad/default.nix

diff --git a/pkgs/by-name/da/datalad/package.nix b/pkgs/by-name/da/datalad/package.nix
new file mode 100644
index 000000000000..e129ee2f3933
--- /dev/null
+++ b/pkgs/by-name/da/datalad/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.datalad
diff --git a/pkgs/by-name/da/datalad/unwrapped.nix b/pkgs/by-name/da/datalad/unwrapped.nix
new file mode 100644
index 000000000000..07a798f46dd8
--- /dev/null
+++ b/pkgs/by-name/da/datalad/unwrapped.nix
@@ -0,0 +1,191 @@
+{
+  buildPythonPackage,
+  lib,
+  setuptools,
+  stdenv,
+  fetchFromGitHub,
+  pythonAtLeast,
+  installShellFiles,
+  git,
+  versioneer,
+  # core
+  platformdirs,
+  chardet,
+  iso8601,
+  humanize,
+  fasteners,
+  packaging,
+  patool,
+  tqdm,
+  annexremote,
+  looseversion,
+  git-annex,
+  # downloaders
+  boto3,
+  keyrings-alt,
+  keyring,
+  msgpack,
+  requests,
+  # publish
+  python-gitlab,
+  # misc
+  argcomplete,
+  pyperclip,
+  python-dateutil,
+  # duecredit
+  duecredit,
+  distro,
+  # win
+  colorama,
+  # tests
+  pytest-retry,
+  pytest-xdist,
+  pytestCheckHook,
+  p7zip,
+  curl,
+  httpretty,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "datalad";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "datalad";
+    repo = "datalad";
+    tag = finalAttrs.version;
+    hash = "sha256-friYRYTKhoLBu3DrG1cAc/QN3gxw6avvRYtUZ3IlStg=";
+  };
+
+  postPatch = ''
+    # Remove vendorized versioneer.py
+    rm versioneer.py
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    git
+  ];
+
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies =
+    finalAttrs.passthru.optional-dependencies.core
+    ++ finalAttrs.passthru.optional-dependencies.downloaders
+    ++ finalAttrs.passthru.optional-dependencies.publish;
+
+  optional-dependencies = {
+    core = [
+      platformdirs
+      chardet
+      distro
+      iso8601
+      humanize
+      fasteners
+      packaging
+      patool
+      tqdm
+      annexremote
+      looseversion
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ];
+    downloaders = [
+      boto3
+      keyrings-alt
+      keyring
+      msgpack
+      requests
+    ];
+    downloaders-extra = [
+      # requests-ftp # not in nixpkgs yet
+    ];
+    publish = [ python-gitlab ];
+    misc = [
+      argcomplete
+      pyperclip
+      python-dateutil
+    ];
+    duecredit = [ duecredit ];
+  };
+
+  postInstall = ''
+    installShellCompletion --cmd datalad \
+      --bash <($out/bin/datalad shell-completion) \
+      --zsh  <($out/bin/datalad shell-completion)
+    wrapProgram $out/bin/datalad \
+      --prefix PATH : "${git-annex}/bin" \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+    export DATALAD_TESTS_NONETWORK=1
+    export PATH="$PATH:$out/bin"
+  '';
+
+  disabledTestMarks = [
+    "flaky"
+  ];
+
+  disabledTests = [
+    # Tries to run `git` and fails
+    "test_reckless"
+    "test_create"
+    "test_subsuperdataset_save"
+
+    # Tries to spawn a subshell and fails
+    "test_shell_completion_source"
+
+    # Times out
+    "test_rerun_unrelated_nonrun_left_run_right"
+
+    # Top five slowest (2/3 of total runtime)
+    "test_files_split"
+    "test_gitannex_local"
+    "test_save_hierarchy"
+    "test_recurse_existing"
+    "test_source_candidate_subdataset"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # pbcopy not found
+    "test_wtf"
+    # hangs
+    "test_keyring"
+  ];
+
+  nativeCheckInputs = [
+    p7zip
+    pytest-retry
+    pytest-xdist
+    pytestCheckHook
+    git-annex
+    curl
+    httpretty
+  ];
+
+  pytestFlags = [
+    # Deprecated in 3.13. Use exc_type_str instead.
+    "-Wignore::DeprecationWarning"
+  ];
+
+  # Tests use ports on localhost
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "datalad" ];
+
+  meta = {
+    description = "Keep code, data, containers under control with git and git-annex";
+    homepage = "https://www.datalad.org";
+    changelog = "https://github.com/datalad/datalad/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      renesat
+      malik
+      sarahec
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
deleted file mode 100644
index 07a798f46dd8..000000000000
--- a/pkgs/development/python-modules/datalad/default.nix
+++ /dev/null
@@ -1,191 +0,0 @@
-{
-  buildPythonPackage,
-  lib,
-  setuptools,
-  stdenv,
-  fetchFromGitHub,
-  pythonAtLeast,
-  installShellFiles,
-  git,
-  versioneer,
-  # core
-  platformdirs,
-  chardet,
-  iso8601,
-  humanize,
-  fasteners,
-  packaging,
-  patool,
-  tqdm,
-  annexremote,
-  looseversion,
-  git-annex,
-  # downloaders
-  boto3,
-  keyrings-alt,
-  keyring,
-  msgpack,
-  requests,
-  # publish
-  python-gitlab,
-  # misc
-  argcomplete,
-  pyperclip,
-  python-dateutil,
-  # duecredit
-  duecredit,
-  distro,
-  # win
-  colorama,
-  # tests
-  pytest-retry,
-  pytest-xdist,
-  pytestCheckHook,
-  p7zip,
-  curl,
-  httpretty,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "datalad";
-  version = "1.3.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "datalad";
-    repo = "datalad";
-    tag = finalAttrs.version;
-    hash = "sha256-friYRYTKhoLBu3DrG1cAc/QN3gxw6avvRYtUZ3IlStg=";
-  };
-
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
-  nativeBuildInputs = [
-    installShellFiles
-    git
-  ];
-
-  build-system = [
-    setuptools
-    versioneer
-  ];
-
-  dependencies =
-    finalAttrs.passthru.optional-dependencies.core
-    ++ finalAttrs.passthru.optional-dependencies.downloaders
-    ++ finalAttrs.passthru.optional-dependencies.publish;
-
-  optional-dependencies = {
-    core = [
-      platformdirs
-      chardet
-      distro
-      iso8601
-      humanize
-      fasteners
-      packaging
-      patool
-      tqdm
-      annexremote
-      looseversion
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ];
-    downloaders = [
-      boto3
-      keyrings-alt
-      keyring
-      msgpack
-      requests
-    ];
-    downloaders-extra = [
-      # requests-ftp # not in nixpkgs yet
-    ];
-    publish = [ python-gitlab ];
-    misc = [
-      argcomplete
-      pyperclip
-      python-dateutil
-    ];
-    duecredit = [ duecredit ];
-  };
-
-  postInstall = ''
-    installShellCompletion --cmd datalad \
-      --bash <($out/bin/datalad shell-completion) \
-      --zsh  <($out/bin/datalad shell-completion)
-    wrapProgram $out/bin/datalad \
-      --prefix PATH : "${git-annex}/bin" \
-      --prefix PYTHONPATH : "$PYTHONPATH"
-  '';
-
-  preCheck = ''
-    export HOME=$TMPDIR
-    export DATALAD_TESTS_NONETWORK=1
-    export PATH="$PATH:$out/bin"
-  '';
-
-  disabledTestMarks = [
-    "flaky"
-  ];
-
-  disabledTests = [
-    # Tries to run `git` and fails
-    "test_reckless"
-    "test_create"
-    "test_subsuperdataset_save"
-
-    # Tries to spawn a subshell and fails
-    "test_shell_completion_source"
-
-    # Times out
-    "test_rerun_unrelated_nonrun_left_run_right"
-
-    # Top five slowest (2/3 of total runtime)
-    "test_files_split"
-    "test_gitannex_local"
-    "test_save_hierarchy"
-    "test_recurse_existing"
-    "test_source_candidate_subdataset"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # pbcopy not found
-    "test_wtf"
-    # hangs
-    "test_keyring"
-  ];
-
-  nativeCheckInputs = [
-    p7zip
-    pytest-retry
-    pytest-xdist
-    pytestCheckHook
-    git-annex
-    curl
-    httpretty
-  ];
-
-  pytestFlags = [
-    # Deprecated in 3.13. Use exc_type_str instead.
-    "-Wignore::DeprecationWarning"
-  ];
-
-  # Tests use ports on localhost
-  __darwinAllowLocalNetworking = true;
-
-  pythonImportsCheck = [ "datalad" ];
-
-  meta = {
-    description = "Keep code, data, containers under control with git and git-annex";
-    homepage = "https://www.datalad.org";
-    changelog = "https://github.com/datalad/datalad/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      renesat
-      malik
-      sarahec
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 719f65761a30..b74314a6dce3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1096,8 +1096,6 @@ with pkgs;
 
   cgit = callPackage ../applications/version-management/cgit { };
 
-  datalad = with python3Packages; toPythonApplication datalad;
-
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
   github-cli = gh;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13afd6ea153f..cbd698ce17e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3624,7 +3624,7 @@ self: super: with self; {
     protoc = pkgs.protobuf;
   };
 
-  datalad = callPackage ../development/python-modules/datalad { };
+  datalad = callPackage ../by-name/da/datalad/unwrapped.nix { };
 
   datalad-gooey = callPackage ../by-name/da/datalad-gooey/unwrapped.nix { };
 
