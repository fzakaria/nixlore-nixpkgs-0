From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coincurve: fix build
Date: Tue, 26 Aug 2025 16:48:45 +0000
Message-ID: <437180.patch.8eb963acfaf5@nixpkgs.nixlore.dev>
In-Reply-To: <437180@nixpkgs.nixlore.dev>
References: <437180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437180/commits/8eb963acfaf569cea9dce0d4ee32ca80942f9e1c
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coincurve/default.nix      | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/coincurve/default.nix b/pkgs/development/python-modules/coincurve/default.nix
index d70b8a020255..56f41ab0f1de 100644
--- a/pkgs/development/python-modules/coincurve/default.nix
+++ b/pkgs/development/python-modules/coincurve/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   cmake,
@@ -35,6 +36,16 @@ buildPythonPackage rec {
     hash = "sha256-+8/CsV2BTKZ5O2LIh5/kOKMfFrkt2Jsjuj37oiOgO6Y=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # Fixes build against modern `hatchling`.
+      # <https://github.com/ofek/coincurve/pull/188>
+      name = "Add `get_cffi_distribution_license_files()`";
+      url = "https://github.com/ofek/coincurve/commit/19597b0869803acfc669d916e43c669e9ffcced7.patch";
+      hash = "sha256-mULl4uS1XNLgcR7jtsaxKjYaYox6Vv3JavgV4u7zXYY=";
+    })
+  ];
+
   build-system = [
     hatchling
     cffi
@@ -56,14 +67,6 @@ buildPythonPackage rec {
     cffi
   ];
 
-  preCheck = ''
-    # https://github.com/ofek/coincurve/blob/master/tox.ini#L20-L22=
-    rm -rf coincurve
-
-    # don't run benchmark tests
-    rm tests/test_bench.py
-  '';
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "coincurve" ];
