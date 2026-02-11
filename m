From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dazel: switch to finalAttrs
Date: Wed, 11 Feb 2026 21:27:17 +0000
Message-ID: <489544.patch.2c39b0b82206@nixpkgs.nixlore.dev>
In-Reply-To: <489544@nixpkgs.nixlore.dev>
References: <489544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489544/commits/2c39b0b82206c3c4f1614d37e63ac3045e377d6b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dazel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dazel/package.nix b/pkgs/by-name/da/dazel/package.nix
index 8e44957875ff..0ee095906d00 100644
--- a/pkgs/by-name/da/dazel/package.nix
+++ b/pkgs/by-name/da/dazel/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   fetchPypi,
 }:
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dazel";
   version = "0.0.43";
   pyproject = true;
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-2enQRKg4CAPGHte02io+EfiW9AmuP3Qi41vNQeChg+8=";
   };
 
@@ -25,4 +25,4 @@ python3Packages.buildPythonApplication rec {
       malt3
     ];
   };
-}
+})
