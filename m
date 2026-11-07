From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylibftdi: migrate to finalAttrs
Date: Sat, 07 Nov 2026 09:47:27 +0000
Message-ID: <584358.patch.dd2c236a34a8@nixpkgs.nixlore.dev>
In-Reply-To: <584358@nixpkgs.nixlore.dev>
References: <584358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584358/commits/dd2c236a34a88b97bfce76408d33c0e44a5493b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibftdi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
index 88e197cefd91..0f3666a476d6 100644
--- a/pkgs/development/python-modules/pylibftdi/default.nix
+++ b/pkgs/development/python-modules/pylibftdi/default.nix
@@ -7,13 +7,13 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylibftdi";
   version = "0.25.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-ARNh/dnv3FLY0/7aOnkXaD8TaOf7XFmtVQ79ZRmwP5k=";
   };
 
@@ -35,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Wrapper to Intra2net's libftdi driver for FTDI's USB devices";
     homepage = "https://pylibftdi.readthedocs.io/";
-    changelog = "https://github.com/codedstructure/pylibftdi/blob/${version}/CHANGES.txt";
+    changelog = "https://github.com/codedstructure/pylibftdi/blob/${finalAttrs.version}/CHANGES.txt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthuszagh ];
   };
-}
+})
