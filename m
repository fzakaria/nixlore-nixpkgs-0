From: "Gabriel Dougherty" <contact@gabrieldougherty.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zmx: add integration tests and versionCheckHook
Date: Sat, 12 Sep 2026 18:09:04 +0000
Message-ID: <562659.patch.c131f33968c2@nixpkgs.nixlore.dev>
In-Reply-To: <562659@nixpkgs.nixlore.dev>
References: <562659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562659/commits/c131f33968c2b8db858040278b266eb6505e7f48
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add integration tests to build so that we catch issues earlier
Add versionCheckHook as basic sanity check on the installed version

Co-authored by: Martin Häcker <spamfaenger@gmx.de>
---
 pkgs/by-name/zm/zmx/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/zm/zmx/package.nix b/pkgs/by-name/zm/zmx/package.nix
index 6cd7bd4002a1..3fcc24c32082 100644
--- a/pkgs/by-name/zm/zmx/package.nix
+++ b/pkgs/by-name/zm/zmx/package.nix
@@ -7,6 +7,10 @@
   writeShellScriptBin,
   zig_0_16,
   nix-update-script,
+  bats,
+  python3,
+  unixtools,
+  versionCheckHook,
 }:
 let
   zig = zig_0_16;
@@ -58,10 +62,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeCheckInputs = [
+    # only needed for postCheck
+    bats
+    python3
+    unixtools.hostname
+  ];
+
   preCheck = ''
     export ZMX_DIR="$TMPDIR/zmx-test"
   '';
 
+  postCheck = ''
+    bats test
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
       --bash <($out/bin/zmx completions bash) \
@@ -69,6 +84,9 @@ stdenv.mkDerivation (finalAttrs: {
       --fish <($out/bin/zmx completions fish)
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
