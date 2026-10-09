From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/64] python3Packages.trytond: use unittestFlags, finalAttrs
Date: Fri, 09 Oct 2026 10:56:25 +0000
Message-ID: <572090.patch.ffc7e5f82ed3@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/ffc7e5f82ed32a02676019168eb50e3f6e361b67
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/trytond/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/trytond/default.nix b/pkgs/development/python-modules/trytond/default.nix
index 59844f2bc2fd..6185b1f55f03 100644
--- a/pkgs/development/python-modules/trytond/default.nix
+++ b/pkgs/development/python-modules/trytond/default.nix
@@ -27,13 +27,14 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "trytond";
   version = "7.8.15";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "trytond";
+    inherit (finalAttrs) version;
     hash = "sha256-YuuefJfB5pF0W2BO48w1uvD4wcXxK8BjdUmp1BCzJpg=";
   };
 
@@ -78,9 +79,8 @@ buildPythonPackage rec {
     export DB_NAME=":memory:";
   '';
 
-  unittestFlagsArray = [
-    "-s"
-    "trytond.tests"
+  unittestFlags = [
+    "--start-directory=trytond.tests"
   ];
 
   meta = {
@@ -94,7 +94,7 @@ buildPythonPackage rec {
       modularity, scalability and security.
     '';
     homepage = "http://www.tryton.org/";
-    changelog = "https://foss.heptapod.net/tryton/tryton/-/blob/trytond-${version}/trytond/CHANGELOG?ref_type=tags";
+    changelog = "https://foss.heptapod.net/tryton/tryton/-/blob/trytond-${finalAttrs.version}/trytond/CHANGELOG?ref_type=tags";
     license = lib.licenses.gpl3Plus;
     broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [
@@ -102,4 +102,4 @@ buildPythonPackage rec {
       johbo
     ];
   };
-}
+})
