From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.wandb: 0.28.2 -> 0.29.0
Date: Wed, 16 Sep 2026 21:41:53 +0000
Message-ID: <564033.patch.89003ae03fa5@nixpkgs.nixlore.dev>
In-Reply-To: <564033@nixpkgs.nixlore.dev>
References: <564033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564033/commits/89003ae03fa54389ebdca8f2d25f38cb2b1f462c
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.28.2...v0.29.0

Changelog: https://github.com/wandb/wandb/blob/v0.29.0/CHANGELOG.md
(cherry picked from commit ce3bdff8b96b1f559e1815688eac168477d22cd9)
---
 pkgs/development/python-modules/wandb/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 2709117eccbc..90ad064083d8 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -5,7 +5,7 @@
   pythonAtLeast,
 
   ## wandb-core
-  buildGoModule,
+  buildGo127Module,
   gitMinimal,
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -33,8 +33,8 @@
   requests,
   sentry-sdk,
   setproctitle,
-  pythonOlder,
   typing-extensions,
+  xxhash,
 
   # tests
   azure-containerregistry,
@@ -80,12 +80,12 @@
 }:
 
 let
-  version = "0.28.2";
+  version = "0.29.0";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-kmgLHb+1NjStqcjMOYPPU2v2js4m8O3b2OpM6BiSbXI=";
+    hash = "sha256-5YkJB5uS9GalNKL+MPf5GVQX/jgWM62nxMVmdnzOXGs=";
   };
 
   wandb-xpu = rustPlatform.buildRustPackage {
@@ -143,7 +143,7 @@ let
     __darwinAllowLocalNetworking = true;
   };
 
-  wandb-core = buildGoModule {
+  wandb-core = buildGo127Module {
     pname = "wandb-core";
     inherit src version;
 
@@ -247,9 +247,8 @@ buildPythonPackage (finalAttrs: {
     requests
     sentry-sdk
     setproctitle
-  ]
-  ++ lib.optionals (pythonOlder "3.12") [
     typing-extensions
+    xxhash
   ];
 
   __darwinAllowLocalNetworking = true;
