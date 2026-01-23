From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] python3Packages.git-filter-repo: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:52 +0000
Message-ID: <482889.patch.a06ade0bdf08@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/a06ade0bdf08162a8ad12e766e12589b7e72f473
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-filter-repo/package.nix   |  5 ++
 pkgs/by-name/gi/git-filter-repo/unwrapped.nix | 71 +++++++++++++++++++
 .../git-filter-repo/default.nix               | 71 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 77 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/gi/git-filter-repo/package.nix
 create mode 100644 pkgs/by-name/gi/git-filter-repo/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/git-filter-repo/default.nix

diff --git a/pkgs/by-name/gi/git-filter-repo/package.nix b/pkgs/by-name/gi/git-filter-repo/package.nix
new file mode 100644
index 000000000000..b0a6f685ae0a
--- /dev/null
+++ b/pkgs/by-name/gi/git-filter-repo/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.git-filter-repo
diff --git a/pkgs/by-name/gi/git-filter-repo/unwrapped.nix b/pkgs/by-name/gi/git-filter-repo/unwrapped.nix
new file mode 100644
index 000000000000..b7ea7afee759
--- /dev/null
+++ b/pkgs/by-name/gi/git-filter-repo/unwrapped.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+  installShellFiles,
+  setuptools-scm,
+  writeScript,
+}:
+
+buildPythonPackage rec {
+  pname = "git-filter-repo";
+  version = "2.47.0";
+  docs_version = "71d71d4be238628bf9cb9b27be79b8bb824ed1a9";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "git_filter_repo";
+    inherit version;
+    hash = "sha256-QRsn5ooIDAemnCM8tSbbwthIsJpy8QR39ERN0IIs8pA=";
+  };
+
+  docs = fetchFromGitHub {
+    owner = "newren";
+    repo = "git-filter-repo";
+    rev = docs_version;
+    hash = "sha256-m9NI7bLR5F+G7f3Dyi4sP6n4qz2i8cdBRuIn0OcpHAw=";
+  };
+
+  postInstall = ''
+    installManPage ${docs}/man1/git-filter-repo.1
+  '';
+
+  build-system = [ setuptools-scm ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "git_filter_repo" ];
+
+  meta = {
+    description = "Quickly rewrite git repository history";
+    homepage = "https://github.com/newren/git-filter-repo";
+    changelog = "https://github.com/newren/git-filter-repo/releases/tag/v${version}";
+    license = with lib.licenses; [
+      mit # or
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [
+      aiotter
+      fab
+    ];
+    mainProgram = "git-filter-repo";
+  };
+
+  passthru.updateScript = writeScript "update-${pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl jq nix-update
+
+    set -eu -o pipefail
+
+    # Update program
+    nix-update ${pname}
+
+    # Update docs
+    docs_latest=$(curl -s https://api.github.com/repos/newren/git-filter-repo/commits/heads/docs/status | jq -r '.sha')
+    [[ "${docs_version}" = "$docs_latest" ]] || update-source-version ${pname} "$docs_latest" --version-key=docs_version --source-key=docs
+  '';
+}
diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
deleted file mode 100644
index b7ea7afee759..000000000000
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchPypi,
-  installShellFiles,
-  setuptools-scm,
-  writeScript,
-}:
-
-buildPythonPackage rec {
-  pname = "git-filter-repo";
-  version = "2.47.0";
-  docs_version = "71d71d4be238628bf9cb9b27be79b8bb824ed1a9";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "git_filter_repo";
-    inherit version;
-    hash = "sha256-QRsn5ooIDAemnCM8tSbbwthIsJpy8QR39ERN0IIs8pA=";
-  };
-
-  docs = fetchFromGitHub {
-    owner = "newren";
-    repo = "git-filter-repo";
-    rev = docs_version;
-    hash = "sha256-m9NI7bLR5F+G7f3Dyi4sP6n4qz2i8cdBRuIn0OcpHAw=";
-  };
-
-  postInstall = ''
-    installManPage ${docs}/man1/git-filter-repo.1
-  '';
-
-  build-system = [ setuptools-scm ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "git_filter_repo" ];
-
-  meta = {
-    description = "Quickly rewrite git repository history";
-    homepage = "https://github.com/newren/git-filter-repo";
-    changelog = "https://github.com/newren/git-filter-repo/releases/tag/v${version}";
-    license = with lib.licenses; [
-      mit # or
-      gpl2Plus
-    ];
-    maintainers = with lib.maintainers; [
-      aiotter
-      fab
-    ];
-    mainProgram = "git-filter-repo";
-  };
-
-  passthru.updateScript = writeScript "update-${pname}" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p common-updater-scripts curl jq nix-update
-
-    set -eu -o pipefail
-
-    # Update program
-    nix-update ${pname}
-
-    # Update docs
-    docs_latest=$(curl -s https://api.github.com/repos/newren/git-filter-repo/commits/heads/docs/status | jq -r '.sha')
-    [[ "${docs_version}" = "$docs_latest" ]] || update-source-version ${pname} "$docs_latest" --version-key=docs_version --source-key=docs
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4619d00a6a18..c9fe5c541942 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1131,8 +1131,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
-
   git-revise = with python3Packages; toPythonApplication git-revise;
 
   ### APPLICATIONS/EMULATORS
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d871f79eb11c..a575ecfffcbf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6258,7 +6258,7 @@ self: super: with self; {
 
   git-dummy = callPackage ../development/python-modules/git-dummy { };
 
-  git-filter-repo = callPackage ../development/python-modules/git-filter-repo { };
+  git-filter-repo = callPackage ../by-name/gi/git-filter-repo/unwrapped.nix { };
 
   git-find-repos = callPackage ../development/python-modules/git-find-repos { };
 
