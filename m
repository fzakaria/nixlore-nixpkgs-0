From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/69] python3Packages.raylib-python-cffi: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:36 +0000
Message-ID: <476981.patch.cf76cb3c9495@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/cf76cb3c9495c700c32e52a816529c1434926020
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/raylib-python-cffi/default.nix      | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
index c7d49044215c..3f4160960c29 100644
--- a/pkgs/development/python-modules/raylib-python-cffi/default.nix
+++ b/pkgs/development/python-modules/raylib-python-cffi/default.nix
@@ -12,10 +12,9 @@
   raygui,
   lib,
   writers,
-  raylib-python-cffi,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "raylib-python-cffi";
   version = "5.5.0.4";
   pyproject = true;
@@ -23,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "electronstudio";
     repo = "raylib-python-cffi";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MKyTpGnup4QmRui2OVBpnyn9KENATWcwYcikOmYX4c8=";
   };
 
@@ -51,7 +50,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pyray" ];
 
   passthru.tests = import ./passthru-tests.nix {
-    inherit src raylib-python-cffi writers;
+    inherit writers;
+    raylib-python-cffi = finalAttrs.finalPackage;
   };
 
   meta = {
@@ -60,4 +60,4 @@ buildPythonPackage rec {
     license = lib.licenses.epl20;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
