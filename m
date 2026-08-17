From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.volkswagencarnet: use finalAttrs
Date: Mon, 17 Aug 2026 17:03:54 +0000
Message-ID: <553676.patch.5fe31bf5e887@nixpkgs.nixlore.dev>
In-Reply-To: <553676@nixpkgs.nixlore.dev>
References: <553676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553676/commits/5fe31bf5e8872d7f7af22c920c682f3e13c28876
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/volkswagencarnet/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/volkswagencarnet/default.nix b/pkgs/development/python-modules/volkswagencarnet/default.nix
index 7a3369fe1fde..0869dfdddd36 100644
--- a/pkgs/development/python-modules/volkswagencarnet/default.nix
+++ b/pkgs/development/python-modules/volkswagencarnet/default.nix
@@ -13,7 +13,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "volkswagencarnet";
   version = "5.5.1";
   pyproject = true;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "robinostlund";
     repo = "volkswagencarnet";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0jjshQOqrqks0M3b6wXcF50iHZG7RmWSWvUt/Vsjtp8=";
   };
 
@@ -54,10 +54,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/robinostlund/volkswagencarnet/releases/tag/${src.tag}";
+    changelog = "https://github.com/robinostlund/volkswagencarnet/releases/tag/${finalAttrs.src.tag}";
     description = "Python library for volkswagen carnet";
     homepage = "https://github.com/robinostlund/volkswagencarnet";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
