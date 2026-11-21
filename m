From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.blessed: 1.25-unstable-2025-12-05 -> 1.52
Date: Sat, 21 Nov 2026 22:08:27 +0000
Message-ID: <591501.patch.4813f8ca4327@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/4813f8ca43276f452c152dc7f2a97d6ec739d427
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blessed/default.nix        | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
index 82c357dfdb8a..443efbcaf5ca 100644
--- a/pkgs/development/python-modules/blessed/default.nix
+++ b/pkgs/development/python-modules/blessed/default.nix
@@ -3,45 +3,41 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
+  jinxed,
   wcwidth,
-  six,
+  pytest-codspeed,
+  pytest-cov-stub,
+  pytest-xdist,
   pytestCheckHook,
-  mock,
-  glibcLocales,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "blessed";
-  # We need https://github.com/jquast/blessed/pull/311 to fix 3.13
-  version = "1.25-unstable-2025-12-05";
+  version = "1.52";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jquast";
     repo = "blessed";
-    rev = "cee680ff7fb3ad31f42ae98582ba74629f1fd6b0";
-    hash = "sha256-4K1W0LXJKkb2wKE6D+IkX3oI5KxkpKbO661W/VTHgts=";
+    tag = finalAttrs.version;
+    hash = "sha256-pAa6AY9lWUbjjGF0v0+7ChfCDxwNQFDV7WM7P5rfLVQ=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
   dependencies = [
+    jinxed
     wcwidth
-    six
   ];
 
   nativeCheckInputs = [
+    pytest-codspeed
+    pytest-cov-stub
+    pytest-xdist
     pytestCheckHook
-    mock
-    glibcLocales
   ];
 
-  # Default tox.ini parameters not needed
-  preCheck = ''
-    rm tox.ini
-  '';
-
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     # Fail with several AssertionError
     "tests/test_sixel.py"
@@ -49,8 +45,9 @@ buildPythonPackage {
 
   meta = {
     homepage = "https://github.com/jquast/blessed";
+    changelog = "https://github.com/jquast/blessed/releases/tag/${finalAttrs.src.tag}";
     description = "Thin, practical wrapper around terminal capabilities in Python";
     maintainers = with lib.maintainers; [ eqyiel ];
     license = lib.licenses.mit;
   };
-}
+})
