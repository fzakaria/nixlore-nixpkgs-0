From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.spsdk-mcu-link: 0.6.6 -> 0.6.14
Date: Sun, 30 Aug 2026 07:14:06 +0000
Message-ID: <557921.patch.2708a629f02a@nixpkgs.nixlore.dev>
In-Reply-To: <557921@nixpkgs.nixlore.dev>
References: <557921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557921/commits/2708a629f02a1ec2cef9ae8d5c493e28fb1e5eee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spsdk-mcu-link/default.nix      | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk-mcu-link/default.nix b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
index 736370c78304..ce5a2a82d6ec 100644
--- a/pkgs/development/python-modules/spsdk-mcu-link/default.nix
+++ b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
@@ -20,16 +20,17 @@
   spsdk-mcu-link,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "spsdk-mcu-link";
-  version = "0.6.6";
+  version = "0.6.14";
   pyproject = true;
+  __structuredAttrs = true;
 
   # Latest tag missing on GitHub
   src = fetchPypi {
     pname = "spsdk_mcu_link";
-    inherit version;
-    hash = "sha256-KISqhJJFtHFCDOFs+Zx0ghX0lGK5tazVqEIOT9gyAQs=";
+    inherit (finalAttrs) version;
+    hash = "sha256-9zcBx/apHX1RG0HbVvl/KzfCi4FRC56U2iSt6l1Urh8=";
   };
 
   build-system = [
@@ -40,6 +41,9 @@ buildPythonPackage rec {
     # unpackaged
     "libusb_package"
     "wasmtime"
+
+    # cyclic dependency
+    "spsdk"
   ];
 
   pythonRelaxDeps = [
@@ -78,4 +82,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
