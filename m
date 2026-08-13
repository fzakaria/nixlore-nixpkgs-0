From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.proton-core: mirate to finalAttrs
Date: Thu, 13 Aug 2026 06:20:23 +0000
Message-ID: <552138.patch.6b80b94ab69c@nixpkgs.nixlore.dev>
In-Reply-To: <552138@nixpkgs.nixlore.dev>
References: <552138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552138/commits/6b80b94ab69c97fa13f4d097c25f90f6abc39beb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/proton-core/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
index a3c60299af29..0964eb4e44f2 100644
--- a/pkgs/development/python-modules/proton-core/default.nix
+++ b/pkgs/development/python-modules/proton-core/default.nix
@@ -13,7 +13,7 @@
   pytest-cov-stub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "proton-core";
   version = "0.7.4";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-core";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WTxFGua0OhgqsxgZJUI3M+WvUeYF9MsYVIa6Us7UfZ0=";
   };
 
@@ -35,14 +35,14 @@ buildPythonPackage rec {
     requests
   ];
 
-  pythonImportsCheck = [ "proton" ];
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
     pyotp
   ];
 
+  pythonImportsCheck = [ "proton" ];
+
   disabledTestPaths = [
     # Single test, requires internet connection
     "tests/test_alternativerouting.py"
@@ -77,4 +77,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
