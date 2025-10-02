From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.whoisdomain: modernize
Date: Thu, 02 Oct 2025 09:14:58 +0000
Message-ID: <447951.patch.02f98dd988e5@nixpkgs.nixlore.dev>
In-Reply-To: <447951@nixpkgs.nixlore.dev>
References: <447951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447951/commits/02f98dd988e55462b763ba1f81214d8251f22ecd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whoisdomain/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/whoisdomain/default.nix b/pkgs/development/python-modules/whoisdomain/default.nix
index 43082cdc760a..3ee27fd7cd91 100644
--- a/pkgs/development/python-modules/whoisdomain/default.nix
+++ b/pkgs/development/python-modules/whoisdomain/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "1.20250929.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "mboot-github";
     repo = "WhoisDomain";
@@ -20,7 +17,7 @@ buildPythonPackage rec {
     hash = "sha256-dyppd/6cBIkiiGm4S3khaNZ2DDyRrxWjeMqGYOMZ9YM=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
   pythonImportsCheck = [ "whoisdomain" ];
 
@@ -29,10 +26,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Module to perform whois lookups";
-    mainProgram = "whoisdomain";
     homepage = "https://github.com/mboot-github/WhoisDomain";
-    changelog = "https://github.com/mboot-github/WhoisDomain/releases/tag/${version}";
+    changelog = "https://github.com/mboot-github/WhoisDomain/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "whoisdomain";
   };
 }
