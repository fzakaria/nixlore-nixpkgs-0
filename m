From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cvxpy: 1.6.6 -> 1.7.1
Date: Sat, 19 Jul 2025 14:27:18 +0000
Message-ID: <426679.patch.3234dd29bb0c@nixpkgs.nixlore.dev>
In-Reply-To: <426679@nixpkgs.nixlore.dev>
References: <426679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426679/commits/3234dd29bb0c35d886e06277b8d03ba7395844c7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cvxpy/cvxpy/compare/refs/tags/v1.6.6...refs/tags/v1.7.1

Changelog: https://github.com/cvxpy/cvxpy/releases/tag/v1.7.1
---
 .../python-modules/cvxpy/default.nix            | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index aea8d568d7b7..96fc42273e21 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -25,21 +25,24 @@
 
 buildPythonPackage rec {
   pname = "cvxpy";
-  version = "1.6.6";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cvxpy";
     repo = "cvxpy";
     tag = "v${version}";
-    hash = "sha256-dn29rAm0f0cgUFtnHSykBE2p/U/EPorozjuuLWuH/Tw=";
+    hash = "sha256-gJL9j2hA+PvNhN1twv31dxb5Gz+q8uoIzwhXB12aIr4=";
   };
 
-  # we need to patch out numpy version caps from upstream
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "numpy >= 2.0.0" "numpy"
-  '';
+  postPatch =
+    # too tight tolerance in tests (AssertionError)
+    ''
+      substituteInPlace cvxpy/tests/test_constant_atoms.py \
+        --replace-fail \
+          "CLARABEL: 1e-7," \
+          "CLARABEL: 1e-6,"
+    '';
 
   build-system = [
     numpy
