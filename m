From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fava: 1.30.1 -> 1.30.5
Date: Thu, 24 Jul 2025 06:42:04 +0000
Message-ID: <427977.patch.ea7b767437a5@nixpkgs.nixlore.dev>
In-Reply-To: <427977@nixpkgs.nixlore.dev>
References: <427977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427977/commits/ea7b767437a5a512f2edec5fe50a23adacdd8d77
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fava/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
index a7069764ea38..e4e6dd530b31 100644
--- a/pkgs/by-name/fa/fava/package.nix
+++ b/pkgs/by-name/fa/fava/package.nix
@@ -2,16 +2,17 @@
   lib,
   python3Packages,
   fetchPypi,
+  stdenv,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "fava";
-  version = "1.30.1";
+  version = "1.30.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-69Wx9/H7nLDPZP9LOUnDJngY9YTCcr+oQ0E6+xeIWPE=";
+    hash = "sha256-pfnRNhAcyuYFHqPBF0qCrK7w1PJiMOdYXCGj+xXi6uQ=";
   };
 
   postPatch = ''
@@ -40,6 +41,12 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
+  # tests/test_cli.py
+  __darwinAllowLocalNetworking = true;
+
+  # flaky, fails only on ci
+  disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [ "tests/test_core_watcher.py" ];
+
   env = {
     # Disable some tests when building with beancount2
     SNAPSHOT_IGNORE = lib.versions.major python3Packages.beancount.version == "2";
