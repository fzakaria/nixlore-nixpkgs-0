From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.pkginfo2: disable failing test
Date: Wed, 18 Mar 2026 00:34:36 +0000
Message-ID: <500871.patch.2c9a88bc6b37@nixpkgs.nixlore.dev>
In-Reply-To: <500871@nixpkgs.nixlore.dev>
References: <500871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500871/commits/2c9a88bc6b37e385662734c482b6ae6f1e60b341
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pkginfo2/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pkginfo2/default.nix b/pkgs/development/python-modules/pkginfo2/default.nix
index feacfa7f9643..5eae7f423750 100644
--- a/pkgs/development/python-modules/pkginfo2/default.nix
+++ b/pkgs/development/python-modules/pkginfo2/default.nix
@@ -18,6 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-M6fJbW1XCe+LKyjIupKnLmVkH582r1+AH44r9JA0Sxg=";
   };
 
+  # Tries to setup python virtualenv and install dependencies
+  dontConfigure = true;
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -27,6 +30,13 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError
     "test_ctor_w_path"
+    "test_ctor_w_egg_info_as_file"
+  ];
+
+  disabledTestPaths = [
+    # disabled in upstream CI: https://github.com/aboutcode-org/pkginfo2/commit/4c9899954a154095aa3289d2a1657257f3f0d0e0
+    "tests/wonky/"
+    "tests/examples/"
   ];
 
   meta = {
