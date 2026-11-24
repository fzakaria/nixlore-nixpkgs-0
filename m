From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hueble: use finalAttrs
Date: Tue, 24 Nov 2026 23:12:33 +0000
Message-ID: <592730.patch.5fa8a4276c46@nixpkgs.nixlore.dev>
In-Reply-To: <592730@nixpkgs.nixlore.dev>
References: <592730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592730/commits/5fa8a4276c46366361fd22a3ebbc89b900ae92ab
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
