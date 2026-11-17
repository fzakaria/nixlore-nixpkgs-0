From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ockam: build the ockam binary
Date: Tue, 17 Nov 2026 11:22:08 +0000
Message-ID: <589468.patch.edab5ad30634@nixpkgs.nixlore.dev>
In-Reply-To: <589468@nixpkgs.nixlore.dev>
References: <589468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589468/commits/edab5ad306343d995a31c00c3611ec6d3bd2484f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/oc/ockam/package.nix | 44 ++++++++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/ockam/package.nix b/pkgs/by-name/oc/ockam/package.nix
index e60fec4c0699..0551c33e3ba4 100644
--- a/pkgs/by-name/oc/ockam/package.nix
+++ b/pkgs/by-name/oc/ockam/package.nix
@@ -1,15 +1,27 @@
 {
   lib,
   fetchFromGitHub,
+  fetchurl,
   rustPlatform,
   git,
   nix-update-script,
   pkg-config,
+  oniguruma,
   openssl,
   sqlite,
+  versionCheckHook,
+  zstd,
   dbus,
 }:
 
+let
+  # The ockam_ebpf crate downloads its prebuilt eBPF program at build time;
+  # building it from source needs bpf-linker and a nightly toolchain.
+  ockam-ebpf = fetchurl {
+    url = "https://github.com/build-trust/ockam-ebpf/releases/download/v0.6.0/ockam_ebpf";
+    hash = "sha256-IPl40/qn8DsZmSu81aag6ANFv/aTdOc11h5oL1ElxG0=";
+  };
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ockam";
   version = "0.157.0";
@@ -31,6 +43,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace $cargoDepsCopy/*/sqlx-sqlite-*/src/connection/establish.rs \
       --replace-fail 'flags |= SQLITE_OPEN_MEMORY;' 'flags |= SQLITE_OPEN_MEMORY | libsqlite3_sys::SQLITE_OPEN_URI;'
+
+    substituteInPlace $cargoDepsCopy/*/ockam_ebpf-*/build.rs \
+      --replace-fail 'if output_versioned.exists() {' 'if true { std::fs::copy("${ockam-ebpf}", &output_versioned).unwrap();'
+
+    # size-of implements its trait for function pointers with calling conventions
+    # that rustc now rejects on targets that don't support them; keep the
+    # portable ones.
+    substituteInPlace $cargoDepsCopy/*/size-of-*/src/core_impls.rs \
+      --replace-fail '"aapcs",' "" \
+      --replace-fail '"cdecl",' "" \
+      --replace-fail '"win64",' "" \
+      --replace-fail '"sysv64",' "" \
+      --replace-fail '"stdcall",' "" \
+      --replace-fail '"fastcall",' ""
+
+    # Newer rustc runs out of query depth on ockam_command's nested async fns
+    sed -i '1i #![recursion_limit = "256"]' implementations/rust/ockam/ockam_command/src/lib.rs
   '';
 
   nativeBuildInputs = [
@@ -38,8 +67,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
+    oniguruma
     openssl
     sqlite
+    zstd
     dbus
   ];
 
@@ -48,12 +79,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # too many tests fail for now
   doCheck = false;
 
-  cargoBuildFlags = [ "--package=ockam" ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  cargoBuildFlags = [
+    "--package=ockam_command"
+    "--bin=ockam"
+  ];
 
   meta = {
     description = "Orchestrate end-to-end encryption, cryptographic identities, mutual authentication, and authorization policies between distributed applications – at massive scale";
     homepage = "https://github.com/build-trust/ockam";
     license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
     maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "ockam";
   };
 })
