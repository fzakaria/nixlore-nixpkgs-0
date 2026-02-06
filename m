From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/68] regrippy: refactor
Date: Fri, 06 Feb 2026 21:30:21 +0000
Message-ID: <487760.patch.ede86ae242b9@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/ede86ae242b9770a2d1acfc0c927eeeb54cd658e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/re/regrippy/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/regrippy/package.nix b/pkgs/by-name/re/regrippy/package.nix
index dcb932a1a39f..8955c058a973 100644
--- a/pkgs/by-name/re/regrippy/package.nix
+++ b/pkgs/by-name/re/regrippy/package.nix
@@ -4,16 +4,13 @@
   fetchPypi,
 }:
 
-let
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "regrippy";
   version = "2.0.2";
-in
-python3Packages.buildPythonApplication {
-  inherit pname version;
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-43Wh5iQE1ihD8aGxDmmwKDkPeMfySP0mdk0XhrVefyc=";
   };
 
@@ -35,4 +32,4 @@ python3Packages.buildPythonApplication {
     maintainers = with lib.maintainers; [ mikehorn ];
     mainProgram = "regrippy";
   };
-}
+})
