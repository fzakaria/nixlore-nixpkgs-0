From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.standardwebhooks: migrate to finalAttrs
Date: Sat, 21 Feb 2026 17:46:20 +0000
Message-ID: <492827.patch.9241e4f210ab@nixpkgs.nixlore.dev>
In-Reply-To: <492827@nixpkgs.nixlore.dev>
References: <492827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492827/commits/9241e4f210ab9360a221a3fb8e96f4b8542417b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/standardwebhooks/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/standardwebhooks/default.nix b/pkgs/development/python-modules/standardwebhooks/default.nix
index 2cdc15003009..d2d248a51d7c 100644
--- a/pkgs/development/python-modules/standardwebhooks/default.nix
+++ b/pkgs/development/python-modules/standardwebhooks/default.nix
@@ -12,13 +12,13 @@
   types-python-dateutil,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "standardwebhooks";
   version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-tVe7LksWraF5pRfsD+bL7FrPl2xWGZIr8pxFf4mkUb0=";
   };
 
@@ -43,4 +43,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
