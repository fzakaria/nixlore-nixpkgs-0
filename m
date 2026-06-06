From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bcdoc: modernize
Date: Sat, 06 Jun 2026 08:39:46 +0000
Message-ID: <528713.patch.58425602c3c0@nixpkgs.nixlore.dev>
In-Reply-To: <528713@nixpkgs.nixlore.dev>
References: <528713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528713/commits/58425602c3c0805dc35eccbacea7c62d594f1474
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcdoc/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bcdoc/default.nix b/pkgs/development/python-modules/bcdoc/default.nix
index 2902dc77cf38..ac66aa8e5cd4 100644
--- a/pkgs/development/python-modules/bcdoc/default.nix
+++ b/pkgs/development/python-modules/bcdoc/default.nix
@@ -7,14 +7,16 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bcdoc";
   version = "0.16.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "f568c182e06883becf7196f227052435cffd45604700c82362ca77d3427b6202";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9WjBguBog77PcZbyJwUkNc/9RWBHAMgjYsp300J7YgI=";
   };
 
   build-system = [ setuptools ];
@@ -27,9 +29,11 @@ buildPythonPackage rec {
   # Tests fail due to nix file timestamp normalization.
   doCheck = false;
 
+  pythonImportsCheck = [ "bcdoc" ];
+
   meta = {
     homepage = "https://github.com/boto/bcdoc";
     license = lib.licenses.asl20;
     description = "ReST document generation tools for botocore";
   };
-}
+})
