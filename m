From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.environs: migrate to finalAttrs
Date: Fri, 20 Feb 2026 06:16:37 +0000
Message-ID: <492371.patch.03b38335bad5@nixpkgs.nixlore.dev>
In-Reply-To: <492371@nixpkgs.nixlore.dev>
References: <492371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492371/commits/03b38335bad5bb94fe33aab696d8e2cf688f0f19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/environs/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/environs/default.nix b/pkgs/development/python-modules/environs/default.nix
index 6da064d6027c..6d5df25eeb6f 100644
--- a/pkgs/development/python-modules/environs/default.nix
+++ b/pkgs/development/python-modules/environs/default.nix
@@ -11,7 +11,7 @@
   python-dotenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "environs";
   version = "14.6.0";
   pyproject = true;
@@ -19,13 +19,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sloria";
     repo = "environs";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-TX8C3KIuvAkC+ArGFz9FXyqxd9pfTgmMqnLuYNIlA4o=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     marshmallow
     python-dotenv
   ];
@@ -40,10 +40,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "environs" ];
 
   meta = {
-    description = "Python modle for environment variable parsing";
+    description = "Python module for environment variable parsing";
     homepage = "https://github.com/sloria/environs";
-    changelog = "https://github.com/sloria/environs/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/sloria/environs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
