From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hyfetch: install shell completions
Date: Thu, 21 Aug 2025 18:30:26 +0000
Message-ID: <435632.patch.35acc490c5f1@nixpkgs.nixlore.dev>
In-Reply-To: <435632@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632/commits/35acc490c5f1fab0898fb2c12201a37b87ad0461
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyfetch/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
index 200449a34646..92ac46b0b59f 100644
--- a/pkgs/by-name/hy/hyfetch/package.nix
+++ b/pkgs/by-name/hy/hyfetch/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  stdenv,
   makeBinaryWrapper,
   pciutils,
   versionCheckHook,
@@ -36,6 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage ./docs/hyfetch.1 ./docs/neowofetch.1
 
     install -m 755 neofetch $out/bin/neowofetch
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd hyfetch \
+      --bash <($out/bin/hyfetch --bpaf-complete-style-bash) \
+      --fish <($out/bin/hyfetch --bpaf-complete-style-fish) \
+      --zsh <($out/bin/hyfetch --bpaf-complete-style-zsh)
   '';
 
   postFixup = ''
