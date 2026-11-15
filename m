From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: `__structuredAttrs` and split outputs
Date: Sun, 15 Nov 2026 01:41:07 +0000
Message-ID: <588426.patch.41b21f5a2029@nixpkgs.nixlore.dev>
In-Reply-To: <588426@nixpkgs.nixlore.dev>
References: <588426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588426/commits/41b21f5a2029829202d6f61fb0dcf224f26cc3f8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crun/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index 991c963d112a..959a269bfd7d 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -25,6 +25,7 @@
   withWasmedge ? false,
   withWasmer ? false,
   withWasmtime ? false,
+  removeReferencesTo,
 }:
 
 let
@@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     go-md2man
     pkg-config
     python3
+    removeReferencesTo
   ];
 
   buildInputs = [
@@ -124,8 +126,15 @@ stdenv.mkDerivation (finalAttrs: {
       "--with-wasmtime"
     ];
 
+  __structuredAttrs = true;
   enableParallelBuilding = true;
   strictDeps = true;
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "man"
+  ];
 
   env = {
     # wamr.c calls two functions directly instead of via dlsym (upstream bug)
@@ -175,6 +184,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
+  postInstall = ''
+    remove-references-to -t $lib/lib/crun/handlers $out/bin/crun
+  '';
+
   meta = {
     changelog = "https://github.com/containers/crun/releases/tag/${finalAttrs.version}";
     description = "Fast and lightweight fully featured OCI runtime and C library for running containers";
