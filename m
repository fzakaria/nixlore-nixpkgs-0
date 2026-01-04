From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencode: install shell completions (bash only)
Date: Sun, 04 Jan 2026 21:44:18 +0000
Message-ID: <476964.patch.78f0bc8e0f72@nixpkgs.nixlore.dev>
In-Reply-To: <476964@nixpkgs.nixlore.dev>
References: <476964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476964/commits/78f0bc8e0f7268dfec6c299d6e2e167fe340b8a7
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to https://github.com/sst/opencode/pull/6239
---
 pkgs/by-name/op/opencode/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 1d6076a7b127..801626c102b4 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -9,6 +9,7 @@
   nix-update-script,
   ripgrep,
   testers,
+  installShellFiles,
   writableTmpDirAsHomeHook,
 }:
 let
@@ -85,8 +86,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     bun
+    installShellFiles
     makeBinaryWrapper
     models-dev
+    writableTmpDirAsHomeHook
   ];
 
   patches = [
@@ -197,6 +200,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           $out/lib/opencode/node_modules/@opentui/$pkgName
       fi
     done
+
+    ${lib.optionalString (stdenvNoCC.hostPlatform.system != "x86_64-darwin") ''
+      installShellCompletion --cmd opencode \
+        --bash <($out/bin/opencode completion)
+    ''}
   '';
 
   passthru = {
