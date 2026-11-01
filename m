From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xnatpy: unbreak by normalizing pname
Date: Sun, 01 Nov 2026 04:14:09 +0000
Message-ID: <581641.patch.65dec5b9d9c5@nixpkgs.nixlore.dev>
In-Reply-To: <581641@nixpkgs.nixlore.dev>
References: <581641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581641/commits/65dec5b9d9c59001c178d312a3f7b80197040e23
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xnatpy/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/xnatpy/default.nix b/pkgs/development/python-modules/xnatpy/default.nix
index 05e5310a1ee0..cc64d0fc82ed 100644
--- a/pkgs/development/python-modules/xnatpy/default.nix
+++ b/pkgs/development/python-modules/xnatpy/default.nix
@@ -15,14 +15,13 @@
   requests,
 }:
 
-buildPythonPackage rec {
-  pname = "xnatpy";
+buildPythonPackage (finalAttrs: {
+  pname = "xnat";
   version = "0.8.1";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "xnat";
-    inherit version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-2hU+fUu058G+z/ecncQJd1D1b3e+9KpbnCxEb+VPWa0=";
   };
 
@@ -57,9 +56,9 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://xnat.readthedocs.io";
     description = "New XNAT client (distinct from pyxnat) that exposes XNAT objects/functions as Python objects/functions";
-    changelog = "https://gitlab.com/radiology/infrastructure/xnatpy/-/blob/${version}/CHANGELOG?ref_type=tags";
+    changelog = "https://gitlab.com/radiology/infrastructure/xnatpy/-/blob/${finalAttrs.version}/CHANGELOG?ref_type=tags";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
     mainProgram = "xnat";
   };
-}
+})
