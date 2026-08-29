From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wandb: 0.28.2 -> 0.29.0
Date: Sat, 29 Aug 2026 21:08:41 +0000
Message-ID: <557826.patch.ce3bdff8b96b@nixpkgs.nixlore.dev>
In-Reply-To: <557826@nixpkgs.nixlore.dev>
References: <557826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557826/commits/ce3bdff8b96b1f559e1815688eac168477d22cd9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.28.2...v0.29.0

Changelog: https://github.com/wandb/wandb/blob/v0.29.0/CHANGELOG.md
---
 pkgs/development/python-modules/wandb/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 4a9e2274a95b..0efde155c5cd 100644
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
