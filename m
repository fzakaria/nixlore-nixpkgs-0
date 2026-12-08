From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npb: 1.2.2 -> 1.3.0
Date: Tue, 08 Dec 2026 03:13:09 +0000
Message-ID: <599056.patch.530e6dbcb9eb@nixpkgs.nixlore.dev>
In-Reply-To: <599056@nixpkgs.nixlore.dev>
References: <599056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599056/commits/530e6dbcb9ebec5102dc9410d5c625e6e456b7b0
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-6.2-sol
---
 pkgs/by-name/np/npb/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
index c215f581c83b..c0512c29747f 100644
--- a/pkgs/by-name/np/npb/package.nix
+++ b/pkgs/by-name/np/npb/package.nix
@@ -6,10 +6,11 @@
   installShellFiles,
   pkg-config,
   zstd,
+  aws-lc,
   sqlite,
   git,
   nix-eval-jobs,
-  nix-output-monitor,
+  rom,
   versionCheckHook,
   nix-update-script,
 }:
@@ -27,7 +28,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npb";
-  version = "1.2.2";
+  version = "1.3.0";
 
   __structuredAttrs = true;
 
@@ -35,14 +36,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "samestep";
     repo = "npb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jGpuGREsth+sI+9EWCcItV9tVTLIFsnhCo89Jj7wdyk=";
+    hash = "sha256-kZHn1pAF+Z7TGQutLJEBKQPNfQb7JLw5TpYk9PnZvCQ=";
   };
 
-  cargoHash = "sha256-ychFjWdbkDiFmYYpv9JTK1k25H2AcBizDkka/LDEmqM=";
+  cargoHash = "sha256-IZHeD3FdYGzhWWGEcvun/nNe8xh5O6hkcyxn5/zR6C0=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional buildCanExecuteHost installShellFiles;
 
   buildInputs = [
+    aws-lc
     sqlite
     zstd
   ];
@@ -57,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     NIX_STORE_BIN = lib.getExe' nix "nix-store";
     NIX_INSTANTIATE_BIN = lib.getExe' nix "nix-instantiate";
     NIX_EVAL_JOBS_BIN = lib.getExe nix-eval-jobs;
-    NOM_BIN = lib.getExe nix-output-monitor;
+    ROM_BIN = lib.getExe rom;
   };
 
   postInstall = lib.optionalString buildCanExecuteHost ''
