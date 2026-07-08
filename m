From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.std-uritemplate: migrate to finalAttrs
Date: Wed, 08 Jul 2026 07:04:29 +0000
Message-ID: <539486.patch.c774789fb2b9@nixpkgs.nixlore.dev>
In-Reply-To: <539486@nixpkgs.nixlore.dev>
References: <539486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539486/commits/c774789fb2b9c0cb4e408f796f136dc9ccd07da3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/std-uritemplate/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index 55d16347bf7f..0dea59c66c6b 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -5,14 +5,14 @@
   poetry-core,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "std-uritemplate";
   version = "2.0.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "std_uritemplate";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-afqeUkc41RG7S5Sz4jk8oFJKrRGOVJJZxU2zZ+BdmFI=";
   };
 
@@ -26,8 +26,8 @@ buildPythonPackage rec {
   meta = {
     description = "Std-uritemplate implementation for Python";
     homepage = "https://github.com/std-uritemplate/std-uritemplate";
-    changelog = "https://github.com/std-uritemplate/std-uritemplate/releases/tag/${version}";
+    changelog = "https://github.com/std-uritemplate/std-uritemplate/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
