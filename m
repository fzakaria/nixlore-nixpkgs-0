From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.viser: switch to finalAttrs
Date: Wed, 29 Apr 2026 22:59:54 +0000
Message-ID: <514883.patch.83a016df5244@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/83a016df52441c04917dbc90d05c58bc4b8ed7f3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked no rebuild
---
 pkgs/development/python-modules/viser/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 13316cf2e98f..32338fb25d3a 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -49,7 +49,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "viser";
   version = "1.0.20";
   pyproject = true;
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "viser-project";
     repo = "viser";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-usnvEvuBNPrqRXV7jh0qw1ppmZgAe1CUhAwd/M5CvC0=";
   };
 
@@ -81,7 +81,7 @@ buildPythonPackage rec {
   ];
 
   yarnOfflineCache = fetchYarnDeps {
-    yarnLock = src + "/src/viser/client/yarn.lock";
+    yarnLock = finalAttrs.src + "/src/viser/client/yarn.lock";
     hash = "sha256-4x+zJIqjVoKmEdOUPGpCuMmlRBfF++3oWtbNYAvd2ko=";
   };
 
@@ -145,10 +145,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/viser-project/viser/releases/tag/${src.tag}";
+    changelog = "https://github.com/viser-project/viser/releases/tag/${finalAttrs.src.tag}";
     description = "Web-based 3D visualization + Python";
     homepage = "https://github.com/nerfstudio-project/viser";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
-}
+})
