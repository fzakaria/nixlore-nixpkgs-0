From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cloup: modernize
Date: Wed, 27 May 2026 18:51:38 +0000
Message-ID: <524961.patch.da7bb00e34ff@nixpkgs.nixlore.dev>
In-Reply-To: <524961@nixpkgs.nixlore.dev>
References: <524961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524961/commits/da7bb00e34ff61cdbee0bbded8da9fa54de08a3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloup/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
index 7770ae9a70ef..3c932709ae66 100644
--- a/pkgs/development/python-modules/cloup/default.nix
+++ b/pkgs/development/python-modules/cloup/default.nix
@@ -7,19 +7,19 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cloup";
   version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-Y3weYo/pjz8gpeRNpZGnK0K/VNfUUnGQvzntX2SvdYU=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ click ];
+  dependencies = [ click ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -28,11 +28,12 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/janLuke/cloup";
     description = "Click extended with option groups, constraints, aliases, help themes";
-    changelog = "https://github.com/janluke/cloup/releases/tag/v${version}";
+    changelog = "https://github.com/janluke/cloup/releases/tag/v${finalAttrs.version}";
     longDescription = ''
-      Enriches Click with option groups, constraints, command aliases, help sections for subcommands, themes for --help and other stuff.
+      Enriches Click with option groups, constraints, command aliases, help sections for
+      subcommands, themes for --help and other stuff.
     '';
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
