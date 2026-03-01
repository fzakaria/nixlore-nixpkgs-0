From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna: use finalAttrs
Date: Sun, 01 Mar 2026 23:49:37 +0000
Message-ID: <495650.patch.79c55f067e9f@nixpkgs.nixlore.dev>
In-Reply-To: <495650@nixpkgs.nixlore.dev>
References: <495650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495650/commits/79c55f067e9f4c3a19a7fd29b263d29042fa98aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optuna/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 69fe3b5c66fc..28342e6903d0 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -41,7 +41,7 @@
   versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "optuna";
   version = "4.7.0";
   pyproject = true;
@@ -49,7 +49,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "optuna";
     repo = "optuna";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-SbEmJ4V4pyxMUx3GPMqBUDLq4AslwichbZNmNwmNm0o=";
   };
 
@@ -105,7 +105,7 @@ buildPythonPackage rec {
     versionCheckHook
   ]
   ++ fakeredis.optional-dependencies.lua
-  ++ optional-dependencies.optional;
+  ++ finalAttrs.passthru.optional-dependencies.optional;
 
   disabledTests = [
     # ValueError: Transform failed with error code 525: error creating static canvas/context for image server
@@ -143,9 +143,9 @@ buildPythonPackage rec {
   meta = {
     description = "Hyperparameter optimization framework";
     homepage = "https://optuna.org/";
-    changelog = "https://github.com/optuna/optuna/releases/tag/${src.tag}";
+    changelog = "https://github.com/optuna/optuna/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ natsukium ];
     mainProgram = "optuna";
   };
-}
+})
