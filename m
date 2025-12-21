From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildDartApplication: remove unused callPackage args
Date: Sun, 21 Dec 2025 03:07:16 +0000
Message-ID: <472861.patch.3f99b6c184ed@nixpkgs.nixlore.dev>
In-Reply-To: <472861@nixpkgs.nixlore.dev>
References: <472861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472861/commits/3f99b6c184edd4340e30b629a040f9be6b1dc3a1
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes cross compilation for at least a few dart applications:
- `nix-build -A pkgsCross.aarch64-multiplatform.domine`
- `nix-build -A pkgsCross.aarch64-multiplatform.unused`

in particular, `dartHooks.override { inherit dart; }` causes
splicing issues (it resolves to a version meant to be used in
`buildInputs`, not `nativeBuildInputs`). but the `dart` argument
turned out to be unused anyways, so just remove it (the hooks pick
up `dart` via the environment -- not via callPackage / substitution).
---
 pkgs/build-support/dart/build-dart-application/default.nix    | 4 ++--
 pkgs/build-support/dart/build-dart-application/generators.nix | 4 ----
 .../dart/build-dart-application/hooks/default.nix             | 1 -
 3 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index aa847b0efdf9..6a0ab1f4be9e 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -70,7 +70,7 @@
 }@args:
 
 let
-  generators = callPackage ./generators.nix { inherit dart; } { buildDrvArgs = args; };
+  generators = callPackage ./generators.nix { } { buildDrvArgs = args; };
 
   pubspecLockFile = builtins.toJSON pubspecLock;
   pubspecLockData = pub2nix.readPubspecLock {
@@ -121,7 +121,7 @@ let
     extraSetupCommands = extraPackageConfigSetup;
   };
 
-  inherit (dartHooks.override { inherit dart; })
+  inherit (dartHooks)
     dartConfigHook
     dartBuildHook
     dartInstallHook
diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
index 409de4cb5d4f..bbdd131d9c49 100644
--- a/pkgs/build-support/dart/build-dart-application/generators.nix
+++ b/pkgs/build-support/dart/build-dart-application/generators.nix
@@ -1,11 +1,7 @@
 {
-  lib,
   stdenvNoCC,
-  dart,
-  dartHooks,
   jq,
   yq,
-  cacert,
 }:
 
 {
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/default.nix b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
index a22db27f4d97..c0bd5ced07d9 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   makeSetupHook,
-  dart,
   yq,
   jq,
   python3,
