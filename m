From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-glanceclient: 4.10.0 -> 4.11.0
Date: Sat, 28 Feb 2026 00:32:47 +0000
Message-ID: <495043.patch.ec0d7a110be9@nixpkgs.nixlore.dev>
In-Reply-To: <495043@nixpkgs.nixlore.dev>
References: <495043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495043/commits/ec0d7a110be9a190b68874f2c14a1d1229d24abd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-glanceclient/default.nix   | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index 4ccad99c4783..a6035fd9b3ee 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -9,8 +9,9 @@
   keystoneauth1,
   requests,
   warlock,
-  oslo-utils,
+  openstacksdk,
   oslo-i18n,
+  oslo-utils,
   wrapt,
   pyopenssl,
   stestr,
@@ -21,7 +22,7 @@
 }:
 let
   pname = "python-glanceclient";
-  version = "4.10.0";
+  version = "4.11.0";
 
   disabledTests = [
     # Skip tests which require networking.
@@ -51,7 +52,7 @@ buildPythonPackage {
   src = fetchPypi {
     pname = "python_glanceclient";
     inherit version;
-    hash = "sha256-/2wtQqF2fFz6PNHSKjcy04qxE9RxrSLE7mShvTlBsQM=";
+    hash = "sha256-XOIRi/50YpNIBZFmF+U3vFsA/UyrP7e7iKT5JTlwVi0=";
   };
 
   postPatch = ''
@@ -74,10 +75,11 @@ buildPythonPackage {
   ];
 
   nativeCheckInputs = [
-    stestr
-    testscenarios
     ddt
+    openstacksdk
     requests-mock
+    stestr
+    testscenarios
   ];
 
   checkPhase = ''
