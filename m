From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.vulture: migrate to finalAttrs
Date: Sat, 04 Jul 2026 15:32:18 +0000
Message-ID: <538412.patch.dd909fe2547a@nixpkgs.nixlore.dev>
In-Reply-To: <538412@nixpkgs.nixlore.dev>
References: <538412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538412/commits/dd909fe2547a9db60eae158618ed51a3e3e42863
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vulture/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/vulture/default.nix b/pkgs/development/python-modules/vulture/default.nix
index 846f01994414..46dbad9a02f4 100644
--- a/pkgs/development/python-modules/vulture/default.nix
+++ b/pkgs/development/python-modules/vulture/default.nix
@@ -9,13 +9,13 @@
   toml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "vulture";
   version = "2.16";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-+Nn24q8DARZko8bCQMl2Wz85KRfTE1/dym1qaNNZ9xc=";
   };
 
@@ -33,9 +33,9 @@ buildPythonPackage rec {
   meta = {
     description = "Finds unused code in Python programs";
     homepage = "https://github.com/jendrikseipp/vulture";
-    changelog = "https://github.com/jendrikseipp/vulture/releases/tag/v${version}";
+    changelog = "https://github.com/jendrikseipp/vulture/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mcwitt ];
     mainProgram = "vulture";
   };
-}
+})
