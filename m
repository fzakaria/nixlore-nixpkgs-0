From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wal-g: 3.0.8 -> 3.0.9
Date: Sat, 07 Mar 2026 01:21:04 +0000
Message-ID: <497414.patch.5d35eca51146@nixpkgs.nixlore.dev>
In-Reply-To: <497414@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414/commits/5d35eca511469848b93badbbe86328cf37180ee5
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to wal-g 3.0.9 and fix the nixpkgs-vet findings for the
refactored package:

- set __structuredAttrs, as required for by-name packages
- restore the brotli and libsodium build tags that upstream had
- fix the broken postInstall concatenation of the MySQL variant

Assisted-by: AI Special Model IT-ZONE/Abracadabra version 0.0.00000001
---
 pkgs/by-name/wa/wal-g-pg/package.nix | 40 +++++++++++++++++++---------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
index e9f3325af58b..f94cd25b7513 100644
--- a/pkgs/by-name/wa/wal-g-pg/package.nix
+++ b/pkgs/by-name/wa/wal-g-pg/package.nix
@@ -7,28 +7,38 @@
   libsodium,
   installShellFiles,
 
-  # Build MySQL variant instead of PostgreSQL
+  # Build the MySQL variant instead of the PostgreSQL one
   mysql ? false,
 }:
 
 let
-  # Shared attributes for wal-g packages
+  # Attributes shared by all wal-g variants
   wal-g-common = finalAttrs: {
-    version = "3.0.8";
+    version = "3.0.9";
+
     src = fetchFromGitHub {
       owner = "wal-g";
       repo = "wal-g";
-      tag = "v${finalAttrs.version}";
-      sha256 = "1ssavyxf4kv135fvfdbvgk747h7qjaanqm6sm6n5jlvz6zfw4cl8";
+      rev = "v${finalAttrs.version}";
+      sha256 = "sha256-QTPgJuCuLxlBqa2QAhV91qX4XTQHIvzAQDntchGpxrQ=";
     };
-    vendorHash = "sha256-K2J/Hi8TQs+UhudgTWsAmPUHKnwKP3cmx21CvDTjs6M=";
+
+    vendorHash = "sha256-Emk6H+nd22/hE/BXwchtz1xD35KztJ8yBeE28jqzTMA=";
+
     nativeBuildInputs = [ installShellFiles ];
+
     buildInputs = [
       brotli
       libsodium
     ];
 
-    # Enable JSON v2 experiment required by wal-g 3.0.8
+    tags = [
+      "brotli"
+      "libsodium"
+    ];
+
+    # wal-g uses the encoding/json/v2 package, which is still gated behind a
+    # Go build experiment.
     env.GOEXPERIMENT = "jsonv2";
   };
 
@@ -38,6 +48,9 @@ let
     wal-g-common finalAttrs
     // {
       pname = "wal-g-pg";
+
+      __structuredAttrs = true;
+
       subPackages = [ "main/pg" ];
 
       ldflags = [
@@ -72,6 +85,9 @@ let
     wal-g-common finalAttrs
     // {
       pname = "wal-g-mysql";
+
+      __structuredAttrs = true;
+
       subPackages = [ "main/mysql" ];
 
       ldflags = [
@@ -83,11 +99,11 @@ let
 
       postInstall = ''
         mv $out/bin/mysql $out/bin/wal-g-mysql
-      ''
-      + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-        installShellCompletion --cmd wal-g-mysql \
-          --bash <($out/bin/wal-g-mysql completion bash) \
-          --zsh <($out/bin/wal-g-mysql completion zsh)
+        ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+          installShellCompletion --cmd wal-g-mysql \
+            --bash <($out/bin/wal-g-mysql completion bash) \
+            --zsh <($out/bin/wal-g-mysql completion zsh)
+        ''}
       '';
 
       meta = {
