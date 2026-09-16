From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.wandb: 0.27.1 -> 0.27.2
Date: Wed, 16 Sep 2026 21:41:49 +0000
Message-ID: <564033.patch.8779dd1c3aa4@nixpkgs.nixlore.dev>
In-Reply-To: <564033@nixpkgs.nixlore.dev>
References: <564033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564033/commits/8779dd1c3aa4b2113819c0bec8f19f75a1812867
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.27.1...v0.27.2

Changelog: https://github.com/wandb/wandb/blob/v0.27.2/CHANGELOG.md
(cherry picked from commit ef58ec45a650d211da7d2defa35a2f748e317f82)
---
 pkgs/development/python-modules/wandb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index e48cfc7dcd74..fd074fd4ac96 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -77,12 +77,12 @@
 }:
 
 let
-  version = "0.27.1";
+  version = "0.27.2";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-gaZUp4yOnajEyJ5pXXOMCPk7uQ5GEGPrrKMgC6NxIAY=";
+    hash = "sha256-guNepG8h8Pl8SaJqImS5UsWNFmPyrWidsXh+q9Es73I=";
   };
 
   wandb-xpu = rustPlatform.buildRustPackage {
@@ -445,7 +445,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "CLI and library for interacting with the Weights and Biases API";
     homepage = "https://github.com/wandb/wandb";
-    changelog = "https://github.com/wandb/wandb/raw/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/wandb/wandb/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ samuela ];
     broken = wandb-xpu.meta.broken || wandb-core.meta.broken;
