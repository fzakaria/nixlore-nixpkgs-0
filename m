From: "Roman" <roman@lerchster.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proton-cli: 2.2.3 -> 2.4.1
Date: Sun, 16 Aug 2026 22:13:20 +0000
Message-ID: <553457.patch.c0d31fe0f86f@nixpkgs.nixlore.dev>
In-Reply-To: <553457@nixpkgs.nixlore.dev>
References: <553457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553457/commits/c0d31fe0f86fc6d92dbf2b28046f822dce289433
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command is now `proton`, with `proton-cli` kept as a second name,
so `subPackages`, `mainProgram` and the completions move with it.

https://github.com/roman-16/proton-cli/releases/tag/v2.4.1

Assisted-by: pi 0.84.2 (Anthropic claude-opus-5)
---
 pkgs/by-name/pr/proton-cli/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
index 98d1c34cb576..b35485c3d758 100644
--- a/pkgs/by-name/pr/proton-cli/package.nix
+++ b/pkgs/by-name/pr/proton-cli/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "proton-cli";
-  version = "2.2.3";
+  version = "2.4.1";
 
   __structuredAttrs = true;
 
@@ -21,12 +21,12 @@ buildGoModule (finalAttrs: {
     owner = "roman-16";
     repo = "proton-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mw+hfBStq0Ga/FrKll92//YjFt0XreZ5tjqZGY0enzw=";
+    hash = "sha256-Kb7/KpTXJzbsBkF0SLqeF35dE6N693X9+hyDpSqreaE=";
   };
 
   vendorHash = "sha256-VjLuSaHW7C1Ar84vusMRjBWVikgVCdLBwd+OFT7ufiQ=";
 
-  subPackages = [ "." ];
+  subPackages = [ "cmd/proton" ];
 
   tags = [ "embed_hv" ];
 
@@ -55,10 +55,14 @@ buildGoModule (finalAttrs: {
   };
 
   postInstall = ''
+    ln -s proton $out/bin/proton-cli
+    installShellCompletion --cmd proton \
+      --bash <($out/bin/proton completion bash) \
+      --fish <($out/bin/proton completion fish) \
+      --zsh  <($out/bin/proton completion zsh)
     installShellCompletion --cmd proton-cli \
-      --bash <($out/bin/proton-cli completion bash) \
-      --fish <($out/bin/proton-cli completion fish) \
-      --zsh  <($out/bin/proton-cli completion zsh)
+      --bash <($out/bin/proton completion bash) \
+      --fish <(echo 'complete -c proton-cli -w proton')
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -71,7 +75,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/roman-16/proton-cli";
     changelog = "https://github.com/roman-16/proton-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    mainProgram = "proton-cli";
+    mainProgram = "proton";
     maintainers = with lib.maintainers; [ roman-16 ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
