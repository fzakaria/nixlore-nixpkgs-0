From: "Tomas Virgl" <739690+tvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] reth: 1.9.3 -> 2.11.0
Date: Sun, 06 Dec 2026 17:28:17 +0000
Message-ID: <598381.patch.2bb210472ff1@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/2bb210472ff1dbffb461f33b2e77b5dde0a61c93
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/paradigmxyz/reth/releases/tag/v2.11.0
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/re/reth/package.nix | 37 ++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reth/package.nix b/pkgs/by-name/re/reth/package.nix
index 9ac86127ae94..75889164cbef 100644
--- a/pkgs/by-name/re/reth/package.nix
+++ b/pkgs/by-name/re/reth/package.nix
@@ -1,40 +1,66 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
+  gnum4,
   libgit2,
+  libxml2,
+  llvmPackages_23,
   nix-update-script,
+  perl,
   pkg-config,
   rust-jemalloc-sys,
   rustPlatform,
+  writableTmpDirAsHomeHook,
   zlib,
   zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "reth";
-  version = "1.9.3";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "paradigmxyz";
     repo = "reth";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zTSwRSSZDINHEkbtTiLP3mgod9lDzFrPxMXq88NTOAM=";
+    hash = "sha256-HA041qzWEN+KfsAyc2vcpcuV5aVWBKoCqMfg9FjtKGk=";
   };
 
-  cargoHash = "sha256-WDe75Sg7y4GfH3dSfY48aXrIBe89skj1VW0NcgtLEVU=";
+  cargoHash = "sha256-jLupFbptiNn9KpGj+fZSRBzwuUeVSMCxj0wpB5XyKng=";
 
   nativeBuildInputs = [
+    gnum4
+    llvmPackages_23.clang
+    perl
     pkg-config
     rustPlatform.bindgenHook
   ];
 
   buildInputs = [
+    aws-lc
     libgit2
+    libxml2
+    llvmPackages_23.llvm
     rust-jemalloc-sys
     zlib
     zstd
   ];
 
+  env = {
+    LLVM_SYS_231_PREFIX = "${llvmPackages_23.llvm.dev}";
+
+    # The source archive does not contain Git metadata.
+    VERGEN_GIT_SHA = "0000000000000000000000000000000000000000";
+    VERGEN_GIT_DESCRIBE = "v${finalAttrs.version}";
+    VERGEN_GIT_DIRTY = "false";
+  };
+
+  # The integration tests start local RPC and snapshot servers.
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   # Some tests fail due to I/O that is unfriendly with nix sandbox.
   checkFlags = [
     "--skip=builder::tests::block_number_node_config_test"
@@ -44,11 +70,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=cli::tests::parse_env_filter_directives"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+  };
 
   meta = {
     description = "Modular Ethereum execution client in Rust by Paradigm";
     homepage = "https://github.com/paradigmxyz/reth";
+    changelog = "https://github.com/paradigmxyz/reth/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       mit
       asl20
