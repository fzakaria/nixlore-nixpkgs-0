From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.crcmod: modernize
Date: Wed, 09 Sep 2026 11:39:31 +0000
Message-ID: <561573.patch.cc9d7e21b41a@nixpkgs.nixlore.dev>
In-Reply-To: <561573@nixpkgs.nixlore.dev>
References: <561573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561573/commits/cc9d7e21b41a613ca0ae949053dc5aec9e9bf517
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crcmod/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/crcmod/default.nix b/pkgs/development/python-modules/crcmod/default.nix
index 2d12cd8ebc89..297092c167fc 100644
--- a/pkgs/development/python-modules/crcmod/default.nix
+++ b/pkgs/development/python-modules/crcmod/default.nix
@@ -5,21 +5,25 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "crcmod";
   version = "1.7";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "07k0hgr42vw2j92cln3klxka81f33knd7459cn3d8aszvfh52w6w";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-3HBRoNtfK9SGZamQ0+wcwwWkZqdzWMpEkoJvQfKDYB4=";
   };
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "crcmod" ];
+
   meta = {
     description = "Python module for generating objects that compute the Cyclic Redundancy Check (CRC)";
     homepage = "https://crcmod.sourceforge.net/";
     license = lib.licenses.mit;
   };
-}
+})
