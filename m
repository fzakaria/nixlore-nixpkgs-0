From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] python3Packages.git-revise: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:53 +0000
Message-ID: <482889.patch.d7038e5c3df5@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/d7038e5c3df56a54940d09a5884337c68fbb069d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-revise/package.nix        |  5 +++
 pkgs/by-name/gi/git-revise/unwrapped.nix      | 45 +++++++++++++++++++
 .../python-modules/git-revise/default.nix     | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 51 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/gi/git-revise/package.nix
 create mode 100644 pkgs/by-name/gi/git-revise/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/git-revise/default.nix

diff --git a/pkgs/by-name/gi/git-revise/package.nix b/pkgs/by-name/gi/git-revise/package.nix
new file mode 100644
index 000000000000..aa9ad1833d48
--- /dev/null
+++ b/pkgs/by-name/gi/git-revise/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.git-revise
diff --git a/pkgs/by-name/gi/git-revise/unwrapped.nix b/pkgs/by-name/gi/git-revise/unwrapped.nix
new file mode 100644
index 000000000000..b7c099dd5b8b
--- /dev/null
+++ b/pkgs/by-name/gi/git-revise/unwrapped.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  git,
+  gnupg,
+  fetchFromGitHub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "git-revise";
+  version = "0.7.0-unstable-2025-01-28";
+  format = "setuptools";
+
+  # Missing tests on PyPI
+  src = fetchFromGitHub {
+    owner = "mystor";
+    repo = "git-revise";
+    rev = "189c9fe150e5587def75c51709246c47c93e3b4d";
+    hash = "sha256-bqhRV0WtWRUKkBG2tEvctxdoYRkcrpL4JZSHYzox8so=";
+  };
+
+  nativeCheckInputs = [
+    git
+    pytestCheckHook
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    gnupg
+  ];
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # `gpg: agent_genkey failed: No agent running`
+    "test_gpgsign"
+  ];
+
+  meta = {
+    description = "Efficiently update, split, and rearrange git commits";
+    homepage = "https://github.com/mystor/git-revise";
+    changelog = "https://github.com/mystor/git-revise/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "git-revise";
+    maintainers = with lib.maintainers; [ _9999years ];
+  };
+}
diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
deleted file mode 100644
index b7c099dd5b8b..000000000000
--- a/pkgs/development/python-modules/git-revise/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  git,
-  gnupg,
-  fetchFromGitHub,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "git-revise";
-  version = "0.7.0-unstable-2025-01-28";
-  format = "setuptools";
-
-  # Missing tests on PyPI
-  src = fetchFromGitHub {
-    owner = "mystor";
-    repo = "git-revise";
-    rev = "189c9fe150e5587def75c51709246c47c93e3b4d";
-    hash = "sha256-bqhRV0WtWRUKkBG2tEvctxdoYRkcrpL4JZSHYzox8so=";
-  };
-
-  nativeCheckInputs = [
-    git
-    pytestCheckHook
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    gnupg
-  ];
-
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # `gpg: agent_genkey failed: No agent running`
-    "test_gpgsign"
-  ];
-
-  meta = {
-    description = "Efficiently update, split, and rearrange git commits";
-    homepage = "https://github.com/mystor/git-revise";
-    changelog = "https://github.com/mystor/git-revise/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    mainProgram = "git-revise";
-    maintainers = with lib.maintainers; [ _9999years ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9fe5c541942..16694e92a099 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1131,8 +1131,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  git-revise = with python3Packages; toPythonApplication git-revise;
-
   ### APPLICATIONS/EMULATORS
 
   _86box-with-roms = _86box.override {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a575ecfffcbf..d9065a51ef1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6262,7 +6262,7 @@ self: super: with self; {
 
   git-find-repos = callPackage ../development/python-modules/git-find-repos { };
 
-  git-revise = callPackage ../development/python-modules/git-revise { };
+  git-revise = callPackage ../by-name/gi/git-revise/unwrapped.nix { };
 
   git-sweep = callPackage ../development/python-modules/git-sweep { };
 
