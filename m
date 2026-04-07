From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mnamer: fix build for requests-cache 1.3.1
Date: Tue, 07 Apr 2026 12:20:14 +0000
Message-ID: <507585.patch.7c577fa670dc@nixpkgs.nixlore.dev>
In-Reply-To: <507585@nixpkgs.nixlore.dev>
References: <507585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507585/commits/7c577fa670dc9e612907218e84f07c08aef23e16
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-requests-cache-version-check.patch    | 33 +++++++++++++++++++
 pkgs/by-name/mn/mnamer/package.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch

diff --git a/pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch b/pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch
new file mode 100644
index 000000000000..2a29976187d0
--- /dev/null
+++ b/pkgs/by-name/mn/mnamer/fix-requests-cache-version-check.patch
@@ -0,0 +1,33 @@
+From 634d56361e967adcd81c3cb839458d3aea99e5db Mon Sep 17 00:00:00 2001
+From: Skid <26208369+skid9000@users.noreply.github.com>
+Date: Sun, 22 Feb 2026 20:28:03 +0100
+Subject: [PATCH] Fix requests_cache version check for 1.3.0
+
+Using the same method provided here : https://github.com/requests-cache/requests-cache/commit/61fae61e07222777eb26a6fb670c4ee6a9cdddb7
+---
+ mnamer/const.py | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/mnamer/const.py b/mnamer/const.py
+index 66510ebf..bf321f41 100644
+--- a/mnamer/const.py
++++ b/mnamer/const.py
+@@ -4,6 +4,7 @@
+ from pathlib import Path
+ from platform import platform, python_version
+ from sys import argv, gettrace, version_info
++from importlib.metadata import version as pkg_version, PackageNotFoundError
+ 
+ VERSION: str
+ 
+@@ -37,8 +38,8 @@
+     requests_version = "N/A"
+ 
+ try:
+-    from requests_cache import __version__ as requests_cache_version
+-except ModuleNotFoundError:
++    requests_cache_version = pkg_version('requests_cache')
++except PackageNotFoundError:
+     requests_cache_version = "N/A"
+ 
+ try:
diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
index d80ae16df58e..e4196ee96fbb 100644
--- a/pkgs/by-name/mn/mnamer/package.nix
+++ b/pkgs/by-name/mn/mnamer/package.nix
@@ -35,6 +35,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   patches = [
     # https://github.com/jkwill87/mnamer/pull/291
     ./cached_session_error.patch
+    # https://github.com/jkwill87/mnamer/pull/333
+    ./fix-requests-cache-version-check.patch
   ];
 
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
