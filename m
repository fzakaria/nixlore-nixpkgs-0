From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] python3Packages.ghrepo-stats: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:51 +0000
Message-ID: <482889.patch.a8c423aa84ec@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/a8c423aa84ec99090cac953e72815957c1681adc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghrepo-stats/package.nix      |  5 ++
 pkgs/by-name/gh/ghrepo-stats/unwrapped.nix    | 47 +++++++++++++++++++
 .../python-modules/ghrepo-stats/default.nix   | 47 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 53 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/gh/ghrepo-stats/package.nix
 create mode 100644 pkgs/by-name/gh/ghrepo-stats/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/ghrepo-stats/default.nix

diff --git a/pkgs/by-name/gh/ghrepo-stats/package.nix b/pkgs/by-name/gh/ghrepo-stats/package.nix
new file mode 100644
index 000000000000..d5856c2f3668
--- /dev/null
+++ b/pkgs/by-name/gh/ghrepo-stats/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.ghrepo-stats
diff --git a/pkgs/by-name/gh/ghrepo-stats/unwrapped.nix b/pkgs/by-name/gh/ghrepo-stats/unwrapped.nix
new file mode 100644
index 000000000000..ee83ba4a47d6
--- /dev/null
+++ b/pkgs/by-name/gh/ghrepo-stats/unwrapped.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  beautifulsoup4,
+  buildPythonPackage,
+  fetchFromGitHub,
+  matplotlib,
+  pygithub,
+}:
+
+buildPythonPackage rec {
+  pname = "ghrepo-stats";
+  version = "0.5.5";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "mrbean-bremen";
+    repo = "ghrepo-stats";
+    tag = "v${version}";
+    hash = "sha256-zdBIX/uetkOAalg4uJPWXRL9WUgNN+hmqUwQDTdzrzA=";
+  };
+
+  postPatch = ''
+    # https://github.com/mrbean-bremen/ghrepo-stats/pull/1
+    substituteInPlace setup.py \
+      --replace "bs4" "beautifulsoup4"
+  '';
+
+  propagatedBuildInputs = [
+    beautifulsoup4
+    matplotlib
+    pygithub
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "ghrepo_stats" ];
+
+  meta = {
+    description = "Python module and CLI tool for GitHub repo statistics";
+    mainProgram = "show-ghstats";
+    homepage = "https://github.com/mrbean-bremen/ghrepo-stats";
+    changelog = "https://github.com/mrbean-bremen/ghrepo-stats/blob/v${version}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/development/python-modules/ghrepo-stats/default.nix b/pkgs/development/python-modules/ghrepo-stats/default.nix
deleted file mode 100644
index ee83ba4a47d6..000000000000
--- a/pkgs/development/python-modules/ghrepo-stats/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  beautifulsoup4,
-  buildPythonPackage,
-  fetchFromGitHub,
-  matplotlib,
-  pygithub,
-}:
-
-buildPythonPackage rec {
-  pname = "ghrepo-stats";
-  version = "0.5.5";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "mrbean-bremen";
-    repo = "ghrepo-stats";
-    tag = "v${version}";
-    hash = "sha256-zdBIX/uetkOAalg4uJPWXRL9WUgNN+hmqUwQDTdzrzA=";
-  };
-
-  postPatch = ''
-    # https://github.com/mrbean-bremen/ghrepo-stats/pull/1
-    substituteInPlace setup.py \
-      --replace "bs4" "beautifulsoup4"
-  '';
-
-  propagatedBuildInputs = [
-    beautifulsoup4
-    matplotlib
-    pygithub
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "ghrepo_stats" ];
-
-  meta = {
-    description = "Python module and CLI tool for GitHub repo statistics";
-    mainProgram = "show-ghstats";
-    homepage = "https://github.com/mrbean-bremen/ghrepo-stats";
-    changelog = "https://github.com/mrbean-bremen/ghrepo-stats/blob/v${version}/CHANGES.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a441c0c3278..4619d00a6a18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1131,8 +1131,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
-
   git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
 
   git-revise = with python3Packages; toPythonApplication git-revise;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa401c25a80a..d871f79eb11c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6238,7 +6238,7 @@ self: super: with self; {
 
   ghp-import = callPackage ../development/python-modules/ghp-import { };
 
-  ghrepo-stats = callPackage ../development/python-modules/ghrepo-stats { };
+  ghrepo-stats = callPackage ../by-name/gh/ghrepo-stats/unwrapped.nix { };
 
   gibberish-detector = callPackage ../development/python-modules/gibberish-detector { };
 
