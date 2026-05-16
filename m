From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-cherry-pick -> ghcherry: 1.5.0 -> 1.6.0
Date: Sat, 16 May 2026 23:21:22 +0000
Message-ID: <521118.patch.b99f2ea02b9a@nixpkgs.nixlore.dev>
In-Reply-To: <521118@nixpkgs.nixlore.dev>
References: <521118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521118/commits/b99f2ea02b9a76eaa3ea921965dfcf1de82dbf82
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-cherry-pick/package.nix | 51 ---------------------
 pkgs/by-name/gh/ghcherry/package.nix       | 52 ++++++++++++++++++++++
 pkgs/top-level/aliases.nix                 |  1 +
 3 files changed, 53 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/gh/gh-cherry-pick/package.nix
 create mode 100644 pkgs/by-name/gh/ghcherry/package.nix

diff --git a/pkgs/by-name/gh/gh-cherry-pick/package.nix b/pkgs/by-name/gh/gh-cherry-pick/package.nix
deleted file mode 100644
index 328f82354b60..000000000000
--- a/pkgs/by-name/gh/gh-cherry-pick/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "gh-cherry-pick";
-  version = "1.5.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "PerchunPak";
-    repo = "gh-cherry-pick";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-a2vhQ9upJYc+t4Juq+eukNc7dzq6MafNxDUULPZs9sQ=";
-  };
-
-  build-system = with python3Packages; [
-    hatchling
-    uv-dynamic-versioning
-  ];
-
-  dependencies = with python3Packages; [
-    cyclopts
-    httpx
-  ];
-
-  # upstream has strict dependency pins, but it doesn't break with slightly
-  # newer/older versions
-  #   (c) upstream maintainer
-  pythonRelaxDeps = true;
-
-  nativeCheckInputs = with python3Packages; [
-    faker
-    pytest-asyncio
-    pytest-cov-stub
-    pytest-httpx
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "gh_cherry_pick" ];
-
-  meta = {
-    description = "Cherry-pick commits across GitHub repositories using only the GitHub API";
-    homepage = "https://github.com/PerchunPak/gh-cherry-pick";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.PerchunPak ];
-    mainProgram = "gh-cherry-pick";
-  };
-})
diff --git a/pkgs/by-name/gh/ghcherry/package.nix b/pkgs/by-name/gh/ghcherry/package.nix
new file mode 100644
index 000000000000..ff15b24f600d
--- /dev/null
+++ b/pkgs/by-name/gh/ghcherry/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ghcherry";
+  version = "1.6.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "PerchunPak";
+    repo = "ghcherry";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yUsYf0v5IZh4yxkG+nu8cG4L/WcJTFDefc//l4v36sY=";
+  };
+
+  build-system = with python3Packages; [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = with python3Packages; [
+    cyclopts
+    httpx
+  ];
+
+  # upstream has strict dependency pins, but it doesn't break with slightly
+  # newer/older versions
+  #   (c) upstream maintainer
+  pythonRelaxDeps = true;
+
+  nativeCheckInputs = with python3Packages; [
+    faker
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-httpx
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "ghcherry" ];
+
+  meta = {
+    description = "Cherry-pick commits across GitHub repositories using only the GitHub API";
+    homepage = "https://github.com/PerchunPak/ghcherry";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.PerchunPak ];
+    mainProgram = "ghcherry";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 51bb2987a152..b9f45c211998 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -838,6 +838,7 @@ mapAliases {
   gfortran12 = throw "gfortran12 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
   gg = throw "'gg' has been renamed to/replaced by 'go-graft'"; # Converted to throw 2025-10-27
   ggobi = throw "'ggobi' has been removed from Nixpkgs, as it is unmaintained and broken"; # Added 2025-05-18
+  gh-cherry-pick = warnAlias "'gh-cherry-pick' has been renamed to 'ghcherry'" ghcherry; # Added 2026-05-17
   gh-copilot = throw "'gh-copilot' has been removed since it has been deprecated and archived upstream. Consider using 'github-copilot-cli' instead"; # Added 2026-01-20
   gImageReader = gimagereader; # Added 2026-02-08
   gImageReader-qt = gimagereader-qt; # Added 2026-02-08
