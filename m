From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: add shell completions
Date: Tue, 17 Mar 2026 21:32:30 +0000
Message-ID: <500840.patch.b16f46999058@nixpkgs.nixlore.dev>
In-Reply-To: <500840@nixpkgs.nixlore.dev>
References: <500840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500840/commits/b16f46999058180e2ca0cc02da7505765a03cb51
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index db326603938d..23629043201a 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenvNoCC,
+  buildPackages,
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -10,6 +11,7 @@
   versionCheckHook,
   nix-update-script,
   rolldown,
+  installShellFiles,
   version ? "2026.3.12",
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -39,6 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     pnpm_10
     nodejs_22
     makeWrapper
+    installShellFiles
   ];
 
   preBuild = ''
@@ -82,6 +85,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString (stdenvNoCC.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenvNoCC.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd openclaw \
+        --bash <(${emulator} $out/bin/openclaw completion --shell bash) \
+        --fish <(${emulator} $out/bin/openclaw completion --shell fish) \
+        --zsh <(${emulator} $out/bin/openclaw completion --shell zsh)
+    ''
+  );
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
