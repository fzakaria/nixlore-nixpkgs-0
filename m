From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiomisc-pytest: 1.3.4 -> 2.0.0
Date: Mon, 24 Aug 2026 10:35:35 +0000
Message-ID: <556037.patch.d43bc5bd7ed5@nixpkgs.nixlore.dev>
In-Reply-To: <556037@nixpkgs.nixlore.dev>
References: <556037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556037/commits/d43bc5bd7ed5bf6252b77237e0b48a5bc421bfd6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiomisc-pytest/default.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiomisc-pytest/default.nix b/pkgs/development/python-modules/aiomisc-pytest/default.nix
index 7fe99ede807d..d7b8b4c7fe6d 100644
--- a/pkgs/development/python-modules/aiomisc-pytest/default.nix
+++ b/pkgs/development/python-modules/aiomisc-pytest/default.nix
@@ -3,25 +3,25 @@
   aiomisc,
   buildPythonPackage,
   fetchPypi,
-  poetry-core,
+  hatchling,
   pytest,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiomisc-pytest";
-  version = "1.3.4";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "aiomisc_pytest";
-    inherit version;
-    hash = "sha256-9Of1pSUcMiIhkz7OW5erF4oDlf/ABkaamDBPg7+WbBE=";
+    inherit (finalAttrs) version;
+    hash = "sha256-cbYrkO6YRSPFfhjgdXzuVA2wY5RyEmWcG+myGZu1TGU=";
   };
 
-  build-system = [ poetry-core ];
-
   pythonRelaxDeps = [ "pytest" ];
 
+  build-system = [ hatchling ];
+
   buildInputs = [ pytest ];
 
   dependencies = [ aiomisc ];
@@ -37,4 +37,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
