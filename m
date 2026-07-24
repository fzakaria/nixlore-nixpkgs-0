From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.scanpy: 1.12.2 -> 1.12.3
Date: Fri, 24 Jul 2026 18:05:36 +0000
Message-ID: <545322.patch.36c0328dfd51@nixpkgs.nixlore.dev>
In-Reply-To: <545322@nixpkgs.nixlore.dev>
References: <545322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545322/commits/36c0328dfd51578a44fbcac3a80c7ff626529091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scverse/scanpy/compare/1.12.2...1.12.3

Changelog: https://github.com/scverse/scanpy/releases/tag/1.12.3
---
 pkgs/development/python-modules/scanpy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
index 4a6d8a50678d..5295783c9764 100644
--- a/pkgs/development/python-modules/scanpy/default.nix
+++ b/pkgs/development/python-modules/scanpy/default.nix
@@ -64,7 +64,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scanpy";
-  version = "1.12.2";
+  version = "1.12.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "scanpy";
     tag = finalAttrs.version;
-    hash = "sha256-0CtFaj0+mCNDLG5h728vJkvYGcsa48SbDd3/Y8TXtQo=";
+    hash = "sha256-/QkkKNwc8RS4dYSkptqJDwRmmP9WDBpBoPtufqKvwqw=";
   };
 
   # Otherwise, several tests fail to be collected:
@@ -240,6 +240,10 @@ buildPythonPackage (finalAttrs: {
     # = 242)
     "test_write"
 
+    # numba thread-count assertions that depend on the host's thread settings
+    "test_numba_thread_limit_restores_previous_value"
+    "test_set_numba_threads_from_settings"
+
     # Snapshot tests failing because of warnings in output
     "scanpy.datasets._datasets.krumsiek11"
     "scanpy.datasets._datasets.toggleswitch"
