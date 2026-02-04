From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pywemo: 1.4.0 -> 2.1.1
Date: Wed, 04 Feb 2026 08:32:33 +0000
Message-ID: <486856.patch.d16ed9a99727@nixpkgs.nixlore.dev>
In-Reply-To: <486856@nixpkgs.nixlore.dev>
References: <486856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486856/commits/d16ed9a99727c4457efddd4d3b9cfcf268cde4ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pywemo/pywemo/releases/tag/2.1.1
---
 pkgs/development/python-modules/pywemo/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pywemo/default.nix b/pkgs/development/python-modules/pywemo/default.nix
index 7149e4493e48..b5e6f7543970 100644
--- a/pkgs/development/python-modules/pywemo/default.nix
+++ b/pkgs/development/python-modules/pywemo/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
   hypothesis,
   ifaddr,
@@ -14,19 +15,20 @@
 
 buildPythonPackage rec {
   pname = "pywemo";
-  version = "1.4.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pywemo";
     repo = "pywemo";
     tag = version;
-    hash = "sha256-XpCRrCJYHv1so5/aHoGrtkgp3RX1NUKPUawJqK/FaG0=";
+    hash = "sha256-IyUahdExD6YNl4vG/bogiLlO8JaRUEslmc5/ZAUMomQ=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    cryptography
     ifaddr
     lxml
     requests
@@ -47,7 +49,7 @@ buildPythonPackage rec {
     description = "Python module to discover and control WeMo devices";
     homepage = "https://github.com/pywemo/pywemo";
     changelog = "https://github.com/pywemo/pywemo/releases/tag/${version}";
-    license = with lib.licenses; [ mit ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
