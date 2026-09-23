From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.canmatrix: migrate to finalAttrs
Date: Wed, 23 Sep 2026 08:48:46 +0000
Message-ID: <566119.patch.512d9447bb0a@nixpkgs.nixlore.dev>
In-Reply-To: <566119@nixpkgs.nixlore.dev>
References: <566119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566119/commits/512d9447bb0a1a68061c1c844c10086ff9bee0f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/canmatrix/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
index daa6c7e09514..fb51cc32e440 100644
--- a/pkgs/development/python-modules/canmatrix/default.nix
+++ b/pkgs/development/python-modules/canmatrix/default.nix
@@ -16,7 +16,7 @@
   xlwt,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "canmatrix";
   version = "1.2";
   pyproject = true;
@@ -24,14 +24,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ebroecker";
     repo = "canmatrix";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-PfegsFha7ernSqnMeaDoLf1jLx1CiOoiYi34dESEgBY=";
   };
 
   postPatch = ''
     # Allows to skip versioneer and use the version from nixpkgs instead
     substituteInPlace setup.py \
-      --replace-fail 'version = versioneer.get_version(),' 'version = "${version}",'
+      --replace-fail 'version = versioneer.get_version(),' 'version = "${finalAttrs.version}",'
   '';
 
   build-system = [ setuptools ];
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     pytest-timeout
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pytestFlags = [
     # long_envvar_name_imports requires stable key value pair ordering
@@ -79,8 +79,8 @@ buildPythonPackage rec {
   meta = {
     description = "Support and convert several CAN (Controller Area Network) database formats";
     homepage = "https://github.com/ebroecker/canmatrix";
-    changelog = "https://github.com/ebroecker/canmatrix/releases/tag/${version}";
+    changelog = "https://github.com/ebroecker/canmatrix/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ sorki ];
   };
-}
+})
