From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sumtypes: modernize
Date: Sun, 30 Aug 2026 10:42:55 +0000
Message-ID: <557974.patch.ce63c5d497a1@nixpkgs.nixlore.dev>
In-Reply-To: <557974@nixpkgs.nixlore.dev>
References: <557974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557974/commits/ce63c5d497a18f74176fc12a63f559e837a00520
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sumtypes/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sumtypes/default.nix b/pkgs/development/python-modules/sumtypes/default.nix
index c9b787218152..9139abfa4b7c 100644
--- a/pkgs/development/python-modules/sumtypes/default.nix
+++ b/pkgs/development/python-modules/sumtypes/default.nix
@@ -7,15 +7,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sumtypes";
   version = "0.1a6";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "radix";
     repo = "sumtypes";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-qwQyFKVnGEqHUqFmUSnHVvedsp2peM6rJZcS90paLOo=";
   };
 
@@ -25,10 +27,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "sumtypes" ];
+
   meta = {
     description = "Algebraic data types for Python";
     homepage = "https://github.com/radix/sumtypes";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ NieDzejkob ];
   };
-}
+})
