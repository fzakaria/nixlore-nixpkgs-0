From: =?utf-8?q?L=C3=A9on_ROUX?= <leon.roux@orangecyberdefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-llvm-cov: fix checkPhase using a writable $HOME
Date: Fri, 05 Dec 2025 04:36:09 +0000
Message-ID: <468002.patch.a8c7a2a2775b@nixpkgs.nixlore.dev>
In-Reply-To: <468002@nixpkgs.nixlore.dev>
References: <468002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468002/commits/a8c7a2a2775bdd1a6e3c16ebe70e45e27a01af09
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d90ae263a6b62eff3fd3fb300a0bd6b88d8beb4a)
---
 pkgs/by-name/ca/cargo-llvm-cov/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-llvm-cov/package.nix b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
index a620b5d61ef4..52db65a97405 100644
--- a/pkgs/by-name/ca/cargo-llvm-cov/package.nix
+++ b/pkgs/by-name/ca/cargo-llvm-cov/package.nix
@@ -20,6 +20,7 @@
   rustPlatform,
   llvmPackages_19,
   gitMinimal,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -63,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
+    writableTmpDirAsHomeHook
   ];
 
   # `cargo-llvm-cov` tests rely on `git ls-files.
