From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.scikit-rf: revise disabledTests
Date: Fri, 13 Nov 2026 19:53:08 +0000
Message-ID: <587817.patch.b33bf6d788fe@nixpkgs.nixlore.dev>
In-Reply-To: <587817@nixpkgs.nixlore.dev>
References: <587817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587817/commits/b33bf6d788fe8b81e64de8400f020a68970f2667
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-rf/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
index c06ecc2400f7..4c3f1039c65e 100644
--- a/pkgs/development/python-modules/scikit-rf/default.nix
+++ b/pkgs/development/python-modules/scikit-rf/default.nix
@@ -80,12 +80,9 @@ buildPythonPackage (finalAttrs: {
 
   pytestFlags = [ "-Wignore::pytest.PytestUnraisableExceptionWarning" ];
 
-  disabledTests = [
-    # numpy.exceptions.VisibleDeprecationWarning: dtype(): align should be
-    #  passed as Python or NumPy boolean but got `align=0`
-    "test_constructor_from_pathlib"
-    "test_constructor_from_pickle"
-    "test_constructor_from_touchstone_special_encoding"
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Tests for an exact 0 but gets 1.6e-17
+    "test_passivity"
   ];
 
   pythonImportsCheck = [ "skrf" ];
