From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treewide: migrate git python packages to by-name
Date: Tue, 22 Jul 2025 18:25:53 +0000
Message-ID: <427531.patch.192456062bba@nixpkgs.nixlore.dev>
In-Reply-To: <427531@nixpkgs.nixlore.dev>
References: <427531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427531/commits/192456062bbadb436c565656492c64f5ea9a8934
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-archive-all/default.nix               | 66 -------------------
 .../version-management/git-imerge/default.nix | 31 ---------
 .../git-publish/default.nix                   | 43 ------------
 .../git-repo-updater/default.nix              | 39 -----------
 .../version-management/git-review/default.nix | 58 ----------------
 pkgs/by-name/gi/git-archive-all/package.nix   | 66 +++++++++++++++++++
 pkgs/by-name/gi/git-imerge/package.nix        | 31 +++++++++
 pkgs/by-name/gi/git-publish/package.nix       | 43 ++++++++++++
 pkgs/by-name/gi/git-repo-updater/package.nix  | 39 +++++++++++
 pkgs/by-name/gi/git-review/package.nix        | 58 ++++++++++++++++
 pkgs/top-level/all-packages.nix               | 11 ----
 11 files changed, 237 insertions(+), 248 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-archive-all/default.nix
 delete mode 100644 pkgs/applications/version-management/git-imerge/default.nix
 delete mode 100644 pkgs/applications/version-management/git-publish/default.nix
 delete mode 100644 pkgs/applications/version-management/git-repo-updater/default.nix
 delete mode 100644 pkgs/applications/version-management/git-review/default.nix
 create mode 100644 pkgs/by-name/gi/git-archive-all/package.nix
 create mode 100644 pkgs/by-name/gi/git-imerge/package.nix
 create mode 100644 pkgs/by-name/gi/git-publish/package.nix
 create mode 100644 pkgs/by-name/gi/git-repo-updater/package.nix
 create mode 100644 pkgs/by-name/gi/git-review/package.nix

diff --git a/pkgs/applications/version-management/git-archive-all/default.nix b/pkgs/applications/version-management/git-archive-all/default.nix
deleted file mode 100644
index 30bcbe8beb39..000000000000
--- a/pkgs/applications/version-management/git-archive-all/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  git,
-  pytestCheckHook,
-  pytest-cov-stub,
-  pytest-mock,
-}:
-
-buildPythonApplication rec {
-  pname = "git-archive-all";
-  version = "1.23.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "Kentzo";
-    repo = "git-archive-all";
-    rev = version;
-    hash = "sha256-fIPjggOx+CEorj1bazz8s81ZdppkTL0OlA5tRqCYZyc=";
-  };
-
-  # * Don't use pinned dependencies
-  # * Remove formatter and coverage generator
-  # * Don't fail on warnings. Almost all tests output this warning:
-  #   ResourceWarning: unclosed file [...]/repo.tar
-  #   https://github.com/Kentzo/git-archive-all/issues/90
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace pycodestyle==2.5.0 "" \
-      --replace pytest==5.2.2 pytest \
-      --replace pytest-cov==2.8.1 "" \
-      --replace pytest-mock==1.11.2 pytest-mock \
-      --replace "filterwarnings = error" ""
-    substituteInPlace test_git_archive_all.py \
-      --replace "import pycodestyle" ""
-  '';
-
-  nativeCheckInputs = [
-    git
-  ];
-
-  checkInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-    pytest-mock
-  ];
-
-  disabledTests = [ "pycodestyle" ];
-
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
-  meta = with lib; {
-    description = "Archive a repository with all its submodules";
-    longDescription = ''
-      A python script wrapper for git-archive that archives a git superproject
-      and its submodules, if it has any. Takes into account .gitattributes
-    '';
-    homepage = "https://github.com/Kentzo/git-archive-all";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fgaz ];
-    mainProgram = "git-archive-all";
-  };
-}
diff --git a/pkgs/applications/version-management/git-imerge/default.nix b/pkgs/applications/version-management/git-imerge/default.nix
deleted file mode 100644
index c096a472f2dc..000000000000
--- a/pkgs/applications/version-management/git-imerge/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  installShellFiles,
-}:
-
-buildPythonApplication rec {
-  pname = "git-imerge";
-  version = "1.2.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "df5818f40164b916eb089a004a47e5b8febae2b4471a827e3aaa4ebec3831a3f";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --bash completions/git-imerge
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/mhagger/git-imerge";
-    description = "Perform a merge between two branches incrementally";
-    license = licenses.gpl2Plus;
-    maintainers = [ ];
-    mainProgram = "git-imerge";
-  };
-}
diff --git a/pkgs/applications/version-management/git-publish/default.nix b/pkgs/applications/version-management/git-publish/default.nix
deleted file mode 100644
index 6596fbeddf3e..000000000000
--- a/pkgs/applications/version-management/git-publish/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  python,
-  perl,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-stdenv.mkDerivation rec {
-  pname = "git-publish";
-  version = "1.8.2";
-
-  src = fetchFromGitHub {
-    owner = "stefanha";
-    repo = "git-publish";
-    rev = "v${version}";
-    hash = "sha256-jjpbr+ZqG4U8/z0PurnXR+IUKQkG3QB8YqhDkH8uu2Y=";
-  };
-
-  nativeBuildInputs = [
-    perl
-    installShellFiles
-  ];
-  buildInputs = [ python ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm0755 git-publish $out/bin/git-publish
-    pod2man git-publish.pod > git-publish.1
-    installManPage git-publish.1
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Prepare and store patch revisions as git tags";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    homepage = "https://github.com/stefanha/git-publish";
-    mainProgram = "git-publish";
-  };
-}
diff --git a/pkgs/applications/version-management/git-repo-updater/default.nix b/pkgs/applications/version-management/git-repo-updater/default.nix
deleted file mode 100644
index a5bfb4b845e4..000000000000
--- a/pkgs/applications/version-management/git-repo-updater/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  hatchling,
-  colorama,
-  fetchPypi,
-  gitpython,
-}:
-
-buildPythonApplication rec {
-  pname = "gitup";
-  version = "0.5.2";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-51DWPJ9JOMrRdWGaiiL4qzo4VFFeT1rG5yyI6Ej+ZRw=";
-  };
-
-  build-system = [ hatchling ];
-  propagatedBuildInputs = [
-    colorama
-    gitpython
-  ];
-
-  # no tests
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Easily update multiple Git repositories at once";
-    homepage = "https://github.com/earwig/git-repo-updater";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      bdesham
-      artturin
-    ];
-    mainProgram = "gitup";
-  };
-}
diff --git a/pkgs/applications/version-management/git-review/default.nix b/pkgs/applications/version-management/git-review/default.nix
deleted file mode 100644
index 783a2525f2a8..000000000000
--- a/pkgs/applications/version-management/git-review/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchgit,
-  pbr,
-  requests,
-  setuptools,
-  gitUpdater,
-}:
-
-buildPythonApplication rec {
-  pname = "git-review";
-  version = "2.5.0";
-  format = "setuptools";
-
-  # Manually set version because prb wants to get it from the git
-  # upstream repository (and we are installing from tarball instead)
-  PBR_VERSION = version;
-
-  # fetchFromGitea fails trying to download archive file
-  src = fetchgit {
-    url = "https://opendev.org/opendev/git-review";
-    tag = version;
-    hash = "sha256-RE5XAUS46Y/jtI0/csR59B9l1gYpHuwGQkbWqoTfxPk=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  nativeBuildInputs = [
-    pbr
-  ];
-
-  propagatedBuildInputs = [
-    requests
-    setuptools # implicit dependency, used to get package version through pkg_resources
-  ];
-
-  # Don't run tests because they pull in external dependencies
-  # (a specific build of gerrit + maven plugins), and I haven't figured
-  # out how to work around this yet.
-  doCheck = false;
-
-  pythonImportsCheck = [ "git_review" ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "Tool to submit code to Gerrit";
-    homepage = "https://opendev.org/opendev/git-review";
-    changelog = "https://docs.opendev.org/opendev/git-review/latest/releasenotes.html#relnotes-${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ kira-bruneau ];
-    mainProgram = "git-review";
-  };
-}
diff --git a/pkgs/by-name/gi/git-archive-all/package.nix b/pkgs/by-name/gi/git-archive-all/package.nix
new file mode 100644
index 000000000000..30bcbe8beb39
--- /dev/null
+++ b/pkgs/by-name/gi/git-archive-all/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  git,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-mock,
+}:
+
+buildPythonApplication rec {
+  pname = "git-archive-all";
+  version = "1.23.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Kentzo";
+    repo = "git-archive-all";
+    rev = version;
+    hash = "sha256-fIPjggOx+CEorj1bazz8s81ZdppkTL0OlA5tRqCYZyc=";
+  };
+
+  # * Don't use pinned dependencies
+  # * Remove formatter and coverage generator
+  # * Don't fail on warnings. Almost all tests output this warning:
+  #   ResourceWarning: unclosed file [...]/repo.tar
+  #   https://github.com/Kentzo/git-archive-all/issues/90
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace pycodestyle==2.5.0 "" \
+      --replace pytest==5.2.2 pytest \
+      --replace pytest-cov==2.8.1 "" \
+      --replace pytest-mock==1.11.2 pytest-mock \
+      --replace "filterwarnings = error" ""
+    substituteInPlace test_git_archive_all.py \
+      --replace "import pycodestyle" ""
+  '';
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-mock
+  ];
+
+  disabledTests = [ "pycodestyle" ];
+
+  preCheck = ''
+    export HOME="$(mktemp -d)"
+  '';
+
+  meta = with lib; {
+    description = "Archive a repository with all its submodules";
+    longDescription = ''
+      A python script wrapper for git-archive that archives a git superproject
+      and its submodules, if it has any. Takes into account .gitattributes
+    '';
+    homepage = "https://github.com/Kentzo/git-archive-all";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fgaz ];
+    mainProgram = "git-archive-all";
+  };
+}
diff --git a/pkgs/by-name/gi/git-imerge/package.nix b/pkgs/by-name/gi/git-imerge/package.nix
new file mode 100644
index 000000000000..c096a472f2dc
--- /dev/null
+++ b/pkgs/by-name/gi/git-imerge/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchPypi,
+  installShellFiles,
+}:
+
+buildPythonApplication rec {
+  pname = "git-imerge";
+  version = "1.2.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "df5818f40164b916eb089a004a47e5b8febae2b4471a827e3aaa4ebec3831a3f";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --bash completions/git-imerge
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/mhagger/git-imerge";
+    description = "Perform a merge between two branches incrementally";
+    license = licenses.gpl2Plus;
+    maintainers = [ ];
+    mainProgram = "git-imerge";
+  };
+}
diff --git a/pkgs/by-name/gi/git-publish/package.nix b/pkgs/by-name/gi/git-publish/package.nix
new file mode 100644
index 000000000000..6596fbeddf3e
--- /dev/null
+++ b/pkgs/by-name/gi/git-publish/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  python,
+  perl,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+stdenv.mkDerivation rec {
+  pname = "git-publish";
+  version = "1.8.2";
+
+  src = fetchFromGitHub {
+    owner = "stefanha";
+    repo = "git-publish";
+    rev = "v${version}";
+    hash = "sha256-jjpbr+ZqG4U8/z0PurnXR+IUKQkG3QB8YqhDkH8uu2Y=";
+  };
+
+  nativeBuildInputs = [
+    perl
+    installShellFiles
+  ];
+  buildInputs = [ python ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0755 git-publish $out/bin/git-publish
+    pod2man git-publish.pod > git-publish.1
+    installManPage git-publish.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Prepare and store patch revisions as git tags";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    homepage = "https://github.com/stefanha/git-publish";
+    mainProgram = "git-publish";
+  };
+}
diff --git a/pkgs/by-name/gi/git-repo-updater/package.nix b/pkgs/by-name/gi/git-repo-updater/package.nix
new file mode 100644
index 000000000000..a5bfb4b845e4
--- /dev/null
+++ b/pkgs/by-name/gi/git-repo-updater/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonApplication,
+  hatchling,
+  colorama,
+  fetchPypi,
+  gitpython,
+}:
+
+buildPythonApplication rec {
+  pname = "gitup";
+  version = "0.5.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-51DWPJ9JOMrRdWGaiiL4qzo4VFFeT1rG5yyI6Ej+ZRw=";
+  };
+
+  build-system = [ hatchling ];
+  propagatedBuildInputs = [
+    colorama
+    gitpython
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Easily update multiple Git repositories at once";
+    homepage = "https://github.com/earwig/git-repo-updater";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      bdesham
+      artturin
+    ];
+    mainProgram = "gitup";
+  };
+}
diff --git a/pkgs/by-name/gi/git-review/package.nix b/pkgs/by-name/gi/git-review/package.nix
new file mode 100644
index 000000000000..783a2525f2a8
--- /dev/null
+++ b/pkgs/by-name/gi/git-review/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchgit,
+  pbr,
+  requests,
+  setuptools,
+  gitUpdater,
+}:
+
+buildPythonApplication rec {
+  pname = "git-review";
+  version = "2.5.0";
+  format = "setuptools";
+
+  # Manually set version because prb wants to get it from the git
+  # upstream repository (and we are installing from tarball instead)
+  PBR_VERSION = version;
+
+  # fetchFromGitea fails trying to download archive file
+  src = fetchgit {
+    url = "https://opendev.org/opendev/git-review";
+    tag = version;
+    hash = "sha256-RE5XAUS46Y/jtI0/csR59B9l1gYpHuwGQkbWqoTfxPk=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    pbr
+  ];
+
+  propagatedBuildInputs = [
+    requests
+    setuptools # implicit dependency, used to get package version through pkg_resources
+  ];
+
+  # Don't run tests because they pull in external dependencies
+  # (a specific build of gerrit + maven plugins), and I haven't figured
+  # out how to work around this yet.
+  doCheck = false;
+
+  pythonImportsCheck = [ "git_review" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "Tool to submit code to Gerrit";
+    homepage = "https://opendev.org/opendev/git-review";
+    changelog = "https://docs.opendev.org/opendev/git-review/latest/releasenotes.html#relnotes-${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ kira-bruneau ];
+    mainProgram = "git-review";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a5a98488650..b607aa7be4d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1282,24 +1282,13 @@ with pkgs;
     python3Packages.callPackage ../applications/version-management/git-annex-remote-googledrive
       { };
 
-  git-archive-all = python3.pkgs.callPackage ../applications/version-management/git-archive-all { };
-
   git-credential-manager = callPackage ../applications/version-management/git-credential-manager { };
 
-  git-imerge = python3Packages.callPackage ../applications/version-management/git-imerge { };
-
-  git-publish = python3Packages.callPackage ../applications/version-management/git-publish { };
-
   git-recent = callPackage ../applications/version-management/git-recent {
     util-linux = if stdenv.hostPlatform.isLinux then util-linuxMinimal else util-linux;
   };
 
   gitRepo = git-repo;
-  git-repo-updater =
-    python3Packages.callPackage ../applications/version-management/git-repo-updater
-      { };
-
-  git-review = python3Packages.callPackage ../applications/version-management/git-review { };
 
   gittyup = libsForQt5.callPackage ../applications/version-management/gittyup { };
 
