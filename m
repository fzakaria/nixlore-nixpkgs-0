From: =?utf-8?q?L=C3=A9on_ROUX?= <leon.roux@orangecyberdefense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-llvm-cov: fix checkPhase using a writable $HOME
Date: Tue, 25 Nov 2025 13:13:09 +0000
Message-ID: <464928.patch.d90ae263a6b6@nixpkgs.nixlore.dev>
In-Reply-To: <464928@nixpkgs.nixlore.dev>
References: <464928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464928/commits/d90ae263a6b62eff3fd3fb300a0bd6b88d8beb4a
X-GitHub-Login: ocdlroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
