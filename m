From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.hueble: use finalAttrs
Date: Thu, 03 Dec 2026 01:25:28 +0000
Message-ID: <596878.patch.b462b5a1346e@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/b462b5a1346e9f15ba041acabe17aa1cc8a63d82
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hueble/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hueble/default.nix b/pkgs/development/python-modules/hueble/default.nix
index a9c19516c38b..e01fc52bb07d 100644
--- a/pkgs/development/python-modules/hueble/default.nix
+++ b/pkgs/development/python-modules/hueble/default.nix
@@ -12,7 +12,7 @@
   stdenv,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hueble";
   version = "2.4.1";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "flip-dots";
     repo = "HueBLE";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+d81XiZ5Ue8XO/SuztD6GMx3WHsCbOfr2XPfDsdY5Ss=";
   };
 
@@ -43,10 +43,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/flip-dots/HueBLE/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/flip-dots/HueBLE/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Python module for controlling Bluetooth Philips Hue lights";
     homepage = "https://github.com/flip-dots/HueBLE";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
