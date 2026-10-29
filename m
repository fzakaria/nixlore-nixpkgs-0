From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] nixos-firewall-tool: run shellcheck as a passthru test
Date: Thu, 29 Oct 2026 06:10:22 +0000
Message-ID: <580394.patch.fadbd12b8867@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/fadbd12b8867df00a4b52b6b6f5ae90005ae1488
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking whether shellcheck can be built forces the whole Haskell
package set while evaluating any NixOS system with a firewall. The
check now runs in passthru.tests instead.
---
 .../by-name/ni/nixos-firewall-tool/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
index 08cf7b138c8a..1f7ae757f0a2 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/package.nix
+++ b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
@@ -3,10 +3,12 @@
   lib,
   bash,
   installShellFiles,
+  runCommand,
   buildPackages,
+  nixosTests,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nixos-firewall-tool";
   version = lib.trivial.release;
   src = builtins.filterSource (name: _: !(lib.hasSuffix ".nix" name)) ./.;
@@ -14,7 +16,6 @@ stdenvNoCC.mkDerivation {
   strictDeps = true;
   buildInputs = [ bash ];
   nativeBuildInputs = [ installShellFiles ];
-  nativeCheckInputs = [ buildPackages.shellcheck-minimal ];
 
   postPatch = ''
     patchShebangs --host nixos-firewall-tool
@@ -26,10 +27,13 @@ stdenvNoCC.mkDerivation {
     installShellCompletion nixos-firewall-tool.{bash,fish}
   '';
 
-  doCheck = buildPackages.shellcheck-minimal.compiler.bootstrapAvailable;
-  checkPhase = ''
-    shellcheck nixos-firewall-tool
-  '';
+  passthru.tests = {
+    shellcheck = runCommand "nixos-firewall-tool-shellcheck" { } ''
+      ${lib.getExe buildPackages.shellcheck-minimal} ${finalAttrs.src}/nixos-firewall-tool
+      touch $out
+    '';
+    inherit (nixosTests) firewall firewall-nftables;
+  };
 
   meta = {
     description = "Tool to temporarily manipulate the NixOS firewall";
@@ -42,4 +46,4 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.linux;
     mainProgram = "nixos-firewall-tool";
   };
-}
+})
