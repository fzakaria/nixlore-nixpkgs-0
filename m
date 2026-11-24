From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnd: use the default rustPlatform, fix static build
Date: Tue, 24 Nov 2026 17:20:53 +0000
Message-ID: <589914.c7139057889@nixpkgs.nixlore.dev>
In-Reply-To: <589914@nixpkgs.nixlore.dev>
References: <589914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589914#issuecomment-7139057889
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works fine.
```patch
diff --git a/pkgs/by-name/nn/nnd/package.nix b/pkgs/by-name/nn/nnd/package.nix
index 1968a3dc83..03ba09531f 100644
--- a/pkgs/by-name/nn/nnd/package.nix
+++ b/pkgs/by-name/nn/nnd/package.nix
@@ -1,11 +1,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  pkgsCross,
+  rustPlatform,
+  pkgsStatic,
+  rust-jemalloc-sys,
 }:
-let
-  inherit (pkgsCross.musl64) rustPlatform;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nnd";
   version = "0.80";
@@ -19,6 +19,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-p3BbXKrTo3ggNGXorVwhANcm6NRzik69jHwn7cM5S1s=";
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isStatic [
+    rust-jemalloc-sys
+  ];
+
+  passthru.tests.static = pkgsStatic.nnd;
+
   meta = {
     description = "Debugger for Linux";
     homepage = "https://github.com/al13n321/nnd/tree/main";
```
