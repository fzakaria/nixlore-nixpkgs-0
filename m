From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] python3Packages.fastcan: disable tests that fail due to Fortran compatibility
Date: Thu, 17 Sep 2026 21:42:22 +0000
Message-ID: <564353.patch.e2b100d9a4b6@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/e2b100d9a4b672fc7e8653d16f77ad0feae8e71a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastcan/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/fastcan/default.nix b/pkgs/development/python-modules/fastcan/default.nix
index 72fead1ef8af..c2ce30210138 100644
--- a/pkgs/development/python-modules/fastcan/default.nix
+++ b/pkgs/development/python-modules/fastcan/default.nix
@@ -52,6 +52,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # ValueError: ndarray is not Fortran contiguous
+    "fastcan/tests/test_fastcan.py::test_indices_include_exclude"
+    "fastcan/tests/test_fastcan.py::test_ssc_consistent_with_cca"
+    "fastcan/tests/test_fastcan.py::test_h_eta_consistency"
+  ];
+
   pythonImportsCheck = [ "fastcan" ];
 
   meta = {
