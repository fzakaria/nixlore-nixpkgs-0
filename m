From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/64] python3Packages.aiotarfile: use unittestFlags, use finalAttrs
Date: Fri, 09 Oct 2026 10:55:46 +0000
Message-ID: <572090.patch.35855da3d5c6@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/35855da3d5c6094f90e72191b350d8eae43d90db
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiotarfile/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiotarfile/default.nix b/pkgs/development/python-modules/aiotarfile/default.nix
index 4008a15e1e1b..90e67bc0cde3 100644
--- a/pkgs/development/python-modules/aiotarfile/default.nix
+++ b/pkgs/development/python-modules/aiotarfile/default.nix
@@ -10,7 +10,7 @@
   semver,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiotarfile";
   version = "0.5.2";
   pyproject = true;
@@ -18,12 +18,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "rhelmot";
     repo = "aiotarfile";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-V88cvVw6ss7iiojhlqDd2frG/gCEH0YKTP0IpgeFASw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-Yf6N615X9ZB+HDp3xehMc3kjKbdsSbIJrqARRXwCRDQ=";
   };
 
@@ -45,7 +45,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ unittestCheckHook ];
 
-  unittestFlagsArray = [ "tests/" ]; # Not sure why it isn't autodiscovered
+  unittestFlags = [ "--start-directory=tests" ]; # Not sure why it isn't autodiscovered
 
   # pyo3-asyncio 0.20 segfaults on the python 3.14 interpreter state.
   doCheck = pythonOlder "3.14";
@@ -55,8 +55,8 @@ buildPythonPackage rec {
   meta = {
     description = "Stream-based, asynchronous tarball processing";
     homepage = "https://github.com/rhelmot/aiotarfile";
-    changelog = "https://github.com/rhelmot/aiotarfile/commits/${src.tag}";
+    changelog = "https://github.com/rhelmot/aiotarfile/commits/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nicoo ];
   };
-}
+})
