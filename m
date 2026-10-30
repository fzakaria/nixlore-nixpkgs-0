From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.iammeter: migrate to finalAttrs
Date: Fri, 30 Oct 2026 09:24:29 +0000
Message-ID: <580895.patch.e9562db87da5@nixpkgs.nixlore.dev>
In-Reply-To: <580895@nixpkgs.nixlore.dev>
References: <580895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580895/commits/e9562db87da5596b0ed0b22d0ae2b4962cb12527
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iammeter/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/iammeter/default.nix b/pkgs/development/python-modules/iammeter/default.nix
index 0823581008bb..d7ac4e66dfa2 100644
--- a/pkgs/development/python-modules/iammeter/default.nix
+++ b/pkgs/development/python-modules/iammeter/default.nix
@@ -8,7 +8,7 @@
   voluptuous,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "iammeter";
   version = "0.3.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lewei50";
     repo = "iammeter_pip_lib";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DzqJ0F1KHu755IxcNW4GqhXg0CsfZEGJf34W3TbY5GA=";
   };
 
@@ -30,16 +30,13 @@ buildPythonPackage rec {
     voluptuous
   ];
 
-  # Module has no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "iammeter" ];
 
   meta = {
     description = "Module to work with the IamMeter API";
     homepage = "https://github.com/lewei50/iammeter_pip_lib";
-    changelog = "https://github.com/lewei50/iammeter_pip_lib/releases/tag/${src.tag}";
+    changelog = "https://github.com/lewei50/iammeter_pip_lib/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
