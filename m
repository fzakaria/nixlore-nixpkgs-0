From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.univers: migrate to finalAttrs
Date: Tue, 05 May 2026 04:25:05 +0000
Message-ID: <516732.patch.adcf4c91fbec@nixpkgs.nixlore.dev>
In-Reply-To: <516732@nixpkgs.nixlore.dev>
References: <516732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516732/commits/adcf4c91fbec81f3da75149acda3fe20ee08823f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/univers/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
index c6dec0de94cc..799e4f66bf9a 100644
--- a/pkgs/development/python-modules/univers/default.nix
+++ b/pkgs/development/python-modules/univers/default.nix
@@ -13,13 +13,13 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "univers";
   version = "32.0.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-+uGHJF9yvuFYHymwsLbpBwSbLqE24+Ur+Njtv+8Q5/A=";
   };
 
@@ -56,7 +56,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library for parsing version ranges and expressions";
     homepage = "https://github.com/aboutcode-org/univers";
-    changelog = "https://github.com/aboutcode-org/univers/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/aboutcode-org/univers/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = with lib.licenses; [
       asl20
       bsd3
@@ -66,4 +66,4 @@ buildPythonPackage rec {
       armijnhemel
     ];
   };
-}
+})
