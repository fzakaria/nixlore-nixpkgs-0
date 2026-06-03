From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/91] python3Packages.pysml: 0.1.5 -> 0.1.8
Date: Wed, 03 Jun 2026 02:53:31 +0000
Message-ID: <527384.patch.6a77322d30a4@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/6a77322d30a442d0282d5b0f9fd9b994da61ac85
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysml/default.nix          | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pysml/default.nix b/pkgs/development/python-modules/pysml/default.nix
index e59b5a018ebf..c563f28ec314 100644
--- a/pkgs/development/python-modules/pysml/default.nix
+++ b/pkgs/development/python-modules/pysml/default.nix
@@ -3,21 +3,21 @@
   aiohttp,
   bitstring,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   poetry-core,
-  pyserial-asyncio-fast,
+  serialx,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysml";
-  version = "0.1.5";
+  version = "0.1.8";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "mtdcr";
+  src = fetchFromCodeberg {
+    owner = "obi";
     repo = "pysml";
-    tag = version;
-    hash = "sha256-cJOf+O/Q+CfX26XQixHEZ/+N7+YsoPadxk/0Zeob2f8=";
+    tag = finalAttrs.version;
+    hash = "sha256-EdFpRQar5C40GCficd+JH/hcumn9YOdkviONG39HdlE=";
   };
 
   build-system = [ poetry-core ];
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     bitstring
-    pyserial-asyncio-fast
+    serialx
   ];
 
   # Module has no tests
@@ -35,9 +35,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library for EDL21 smart meters using Smart Message Language (SML)";
-    homepage = "https://github.com/mtdcr/pysml";
-    changelog = "https://github.com/mtdcr/pysml/releases/tag/${src.tag}";
+    homepage = "https://codeberg.org/obi/pysml";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
