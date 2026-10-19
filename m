From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx.rustcheds: 1.1.2 -> 1.1.4
Date: Mon, 19 Oct 2026 12:28:29 +0000
Message-ID: <575980.patch.3d6b33bd18eb@nixpkgs.nixlore.dev>
In-Reply-To: <575980@nixpkgs.nixlore.dev>
References: <575980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575980/commits/3d6b33bd18eb47819858595ec9bd073ebf0676c5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin llvmPackages_22 to fix build for scx_mavd:

scx_rustscheds>   called `Resu
lt::unwrap()` on an `Err` value: scx_mavd registers cid-form struct_ops
sched_ext_ops_cid but is built with clang 21.1.8, and clang before 22
mishandles arena memory (memset() on it is lowered without the address
space cast), which cid-form schedulers dependon. Use clang >= 22, or set
SCX_ALLOW_OLD_CLANG=1 to build anyway.

(cherry picked from commit 64bb92e106366cc84098f1b8570013780740c7e3)
---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 4a9da15a7ae5..f81336fe77d4 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  llvmPackages,
+  llvmPackages_22, # scx_mavd fails to build on clang <= 21. FIXME: Remove once llvmPackages defaults to clang >= 22
   pkg-config,
   elfutils,
   zlib,
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx_rustscheds";
-  version = "1.1.2";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-igrmrfimVOEJnFxMr9ghN6lAHwEBSFLLVrB2MQ72PXI=";
+    hash = "sha256-V+YokID74tDLR1urSeinsX3HePLBP9HFeo/NYMolH1A=";
   };
 
-  cargoHash = "sha256-CTEVdvw6aG/fFas2Fk3x9o4Sp2k3lHO/OLwUM8t9UjE=";
+  cargoHash = "sha256-ZXn8wko5rthNkpu6BaVciKDYb1CXUQvfSmH3iSSjLZ0=";
 
   nativeBuildInputs = [
     pkg-config
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
-    BPF_CLANG = lib.getExe llvmPackages.clang;
+    BPF_CLANG = lib.getExe llvmPackages_22.clang;
     RUSTFLAGS = lib.concatStringsSep " " [
       "-C relocation-model=pic"
       "-C link-args=-lelf"
@@ -83,18 +83,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.tests.basic = nixosTests.scx;
   passthru.updateScript = nix-update-script { };
   passthru.schedulers = [
+    "scx_arena_libarena_selftests" # tool
     "scx_beerland"
     "scx_bpfland"
     "scx_cake"
     "scx_chaos"
-    "scx_characterize"
+    "scx_characterize" # tool
     "scx_cosmos"
+    "scx_eevdf"
     "scx_flash"
     "scx_flow"
     "scx_forge"
     "scx_lavd"
     "scx_layered"
+    "scx_mavd"
     "scx_mitosis"
+    "scx_mlfq"
+    "scx_nitosis"
     "scx_p2dq"
     "scx_pandemonium"
     "scx_rlfifo"
