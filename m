From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mnamer: 2.6.0 -> 2.7.2; enable versionCheckHook
Date: Sun, 27 Sep 2026 14:16:01 +0000
Message-ID: <567513.patch.8dff37219d3b@nixpkgs.nixlore.dev>
In-Reply-To: <567513@nixpkgs.nixlore.dev>
References: <567513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567513/commits/8dff37219d3b3d663a906615c52e9a19fc66f6cc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mn/mnamer/cached_session_error.patch      | 28 ----------------
 .../fix-requests-cache-version-check.patch    | 33 -------------------
 pkgs/by-name/mn/mnamer/package.nix            | 17 ++++------
 3 files changed, 7 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/mn/mnamer/cached_session_error.patch
 delete mode 100644 pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch

diff --git a/pkgs/by-name/mn/mnamer/cached_session_error.patch b/pkgs/by-name/mn/mnamer/cached_session_error.patch
deleted file mode 100644
index f6a3d9a15f2f..000000000000
--- a/pkgs/by-name/mn/mnamer/cached_session_error.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 94ea94de526770e783d04d75b981dfa3ac90fd20 Mon Sep 17 00:00:00 2001
-From: o7-machienhum <ryan.cjw@gmail.com>
-Date: Tue, 30 Jan 2024 03:29:09 -0800
-Subject: [PATCH] Fixes crash
-
----
- mnamer/utils.py | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/mnamer/utils.py b/mnamer/utils.py
-index 84df7870..8eba68f8 100644
---- a/mnamer/utils.py
-+++ b/mnamer/utils.py
-@@ -256,7 +256,6 @@ def request_json(
-         "like Gecko) Chrome/79.0.3945.88 Safari/537.36"
-     )
- 
--    initial_cache_state = session._disabled  # yes, i'm a bad person
-     try:
-         session._disabled = not cache
-         response = session.request(
-@@ -272,8 +271,6 @@ def request_json(
-     except:
-         content = None
-         status = 500
--    finally:
--        session._disabled = initial_cache_state
-     return status, (content or {})
diff --git a/pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch b/pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch
deleted file mode 100644
index 2a29976187d0..000000000000
--- a/pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 634d56361e967adcd81c3cb839458d3aea99e5db Mon Sep 17 00:00:00 2001
-From: Skid <26208369+skid9000@users.noreply.github.com>
-Date: Sun, 22 Feb 2026 20:28:03 +0100
-Subject: [PATCH] Fix requests_cache version check for 1.3.0
-
-Using the same method provided here : https://github.com/requests-cache/requests-cache/commit/61fae61e07222777eb26a6fb670c4ee6a9cdddb7
----
- mnamer/const.py | 5 +++--
- 1 file changed, 3 insertions(+), 2 deletions(-)
-
-diff --git a/mnamer/const.py b/mnamer/const.py
-index 66510ebf..bf321f41 100644
---- a/mnamer/const.py
-+++ b/mnamer/const.py
-@@ -4,6 +4,7 @@
- from pathlib import Path
- from platform import platform, python_version
- from sys import argv, gettrace, version_info
-+from importlib.metadata import version as pkg_version, PackageNotFoundError
- 
- VERSION: str
- 
-@@ -37,8 +38,8 @@
-     requests_version = "N/A"
- 
- try:
--    from requests_cache import __version__ as requests_cache_version
--except ModuleNotFoundError:
-+    requests_cache_version = pkg_version('requests_cache')
-+except PackageNotFoundError:
-     requests_cache_version = "N/A"
- 
- try:
diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
index e4196ee96fbb..55af2881cf3d 100644
--- a/pkgs/by-name/mn/mnamer/package.nix
+++ b/pkgs/by-name/mn/mnamer/package.nix
@@ -1,19 +1,20 @@
 {
+  lib,
   python3Packages,
   fetchFromGitHub,
-  lib,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mnamer";
-  version = "2.6.0";
+  version = "2.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jkwill87";
     repo = "mnamer";
     tag = finalAttrs.version;
-    sha256 = "sha256-lu1DWbR7LkaRddeAAHBWM61cnEZG4KVZdQWWRsbghb8=";
+    hash = "sha256-GH5HTN8JjvYDKuiqSNsv6Nbmj1ERNyQN+qPDKcpY0fI=";
   };
 
   build-system = with python3Packages; [
@@ -32,15 +33,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
-  patches = [
-    # https://github.com/jkwill87/mnamer/pull/291
-    ./cached_session_error.patch
-    # https://github.com/jkwill87/mnamer/pull/333
-    ./fix-requests-cache-version-check.patch
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    versionCheckHook
   ];
 
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
-
   # disable test that fail (networking, etc)
   disabledTests = [
     "network"
