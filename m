From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hydra: re-use cargoDeps accross all packages
Date: Thu, 03 Dec 2026 21:40:29 +0000
Message-ID: <597219.patch.4c8c1641b1f9@nixpkgs.nixlore.dev>
In-Reply-To: <597219@nixpkgs.nixlore.dev>
References: <597219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597219/commits/4c8c1641b1f9d35813aec6a50d6034aacb5146c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ddeedd19d0c5be757b561b1accba3172ad31f5cb)
---
 pkgs/by-name/hy/hydra-ad-hoc/package.nix       | 2 +-
 pkgs/by-name/hy/hydra-builder/package.nix      | 2 +-
 pkgs/by-name/hy/hydra-evaluator/package.nix    | 2 +-
 pkgs/by-name/hy/hydra-queue-runner/package.nix | 2 +-
 pkgs/by-name/hy/hydra-ws/package.nix           | 2 +-
 pkgs/by-name/hy/hydra/package.nix              | 8 ++++++++
 6 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hy/hydra-ad-hoc/package.nix b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
index c607b00ba870..088dbb2699a8 100644
--- a/pkgs/by-name/hy/hydra-ad-hoc/package.nix
+++ b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
+  inherit (hydra) cargoDeps;
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index 7efd9f4e98be..d97261058342 100644
--- a/pkgs/by-name/hy/hydra-builder/package.nix
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
+  inherit (hydra) cargoDeps;
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-evaluator/package.nix b/pkgs/by-name/hy/hydra-evaluator/package.nix
index 3bca52ed3545..8b8db3f79f3e 100644
--- a/pkgs/by-name/hy/hydra-evaluator/package.nix
+++ b/pkgs/by-name/hy/hydra-evaluator/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
+  inherit (hydra) cargoDeps;
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-queue-runner/package.nix b/pkgs/by-name/hy/hydra-queue-runner/package.nix
index 79739fdbdf4a..b157d544d652 100644
--- a/pkgs/by-name/hy/hydra-queue-runner/package.nix
+++ b/pkgs/by-name/hy/hydra-queue-runner/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
+  inherit (hydra) cargoDeps;
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-ws/package.nix b/pkgs/by-name/hy/hydra-ws/package.nix
index 1b8694b2468a..59f2a0f8c915 100644
--- a/pkgs/by-name/hy/hydra-ws/package.nix
+++ b/pkgs/by-name/hy/hydra-ws/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
+  inherit (hydra) cargoDeps;
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index d35994e537f7..ebec0c9e97fe 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -7,6 +7,7 @@
   nix-eval-jobs,
   nixosTests,
   perlPackages,
+  rustPlatform,
   buildEnv,
   unstableGitUpdater,
 
@@ -252,6 +253,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit hydraPrograms nix-perl perlDeps;
+    # Shared by the Rust components built from the same source:
+    # hydra-{ad-hoc,builder,evaluator,queue-runner,ws}
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs) src;
+      name = "hydra-${finalAttrs.version}";
+      hash = "sha256-ARCmDCIEPfZhgL2NOHHdRr6x8q8UWAPvMxW1d5TKJ3E=";
+    };
     nix = nixComponents.nix-cli;
     tests = { inherit (nixosTests) hydra; };
     updateScript = unstableGitUpdater { };
