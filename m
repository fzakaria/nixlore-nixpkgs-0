From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nfcpy: modernize
Date: Mon, 16 Nov 2026 23:09:22 +0000
Message-ID: <589226.patch.f9e00099dd86@nixpkgs.nixlore.dev>
In-Reply-To: <589226@nixpkgs.nixlore.dev>
References: <589226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589226/commits/f9e00099dd86f196bd13b054b60b02402e779b11
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nfcpy/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nfcpy/default.nix b/pkgs/development/python-modules/nfcpy/default.nix
index 9a73fc120b7b..95b70f097ece 100644
--- a/pkgs/development/python-modules/nfcpy/default.nix
+++ b/pkgs/development/python-modules/nfcpy/default.nix
@@ -10,21 +10,24 @@
   pytest-tornasync,
   pytest-mock,
   pytestCheckHook,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nfcpy";
   version = "1.0.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nfcpy";
     repo = "nfcpy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HFWOCiz6ISfxEeC6KPKNKGZoHvFjFGUn7QJWnwvJKYw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     libusb1
     ndeflib
     pydes
@@ -51,8 +54,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module to read/write NFC tags or communicate with another NFC device";
     homepage = "https://github.com/nfcpy/nfcpy";
-    changelog = "https://github.com/nfcpy/nfcpy/blob/v${version}/HISTORY.rst";
+    changelog = "https://github.com/nfcpy/nfcpy/blob/${finalAttrs.src.tag}/HISTORY.rst";
     license = lib.licenses.eupl11;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
