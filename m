From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.motionblindsble: migrate to finalAttrs
Date: Mon, 26 Oct 2026 14:00:36 +0000
Message-ID: <579235.patch.e338dea62768@nixpkgs.nixlore.dev>
In-Reply-To: <579235@nixpkgs.nixlore.dev>
References: <579235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579235/commits/e338dea6276803157d93bf2210283556ecc7febd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/motionblindsble/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/motionblindsble/default.nix b/pkgs/development/python-modules/motionblindsble/default.nix
index 2d1596a95bcb..017324340123 100644
--- a/pkgs/development/python-modules/motionblindsble/default.nix
+++ b/pkgs/development/python-modules/motionblindsble/default.nix
@@ -10,7 +10,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "motionblindsble";
   version = "0.1.4";
   pyproject = true;
@@ -18,13 +18,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "LennP";
     repo = "motionblindsble";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-UG8+hId743z3UIR6DcWuEgQCbKaY5CD+Bw8mqIeWscY=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "{{VERSION_PLACEHOLDER}}" "${version}"
+      --replace-fail "{{VERSION_PLACEHOLDER}}" "${finalAttrs.version}"
   '';
 
   build-system = [ setuptools ];
@@ -50,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to interface with Motionblinds motors using Bluetooth Low Energy (BLE)";
     homepage = "https://github.com/LennP/motionblindsble";
-    changelog = "https://github.com/LennP/motionblindsble/releases/tag/${version}";
+    changelog = "https://github.com/LennP/motionblindsble/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
