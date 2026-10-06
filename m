From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx_rustscheds: install shell completions for scxtop and scx_flow
Date: Tue, 06 Oct 2026 05:18:04 +0000
Message-ID: <570760.patch.2de765ee9f74@nixpkgs.nixlore.dev>
In-Reply-To: <570760@nixpkgs.nixlore.dev>
References: <570760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570760/commits/2de765ee9f740caac804ce35e4b978e27ba7f3f9
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index 6d1b52807861..da76c1e1336f 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   llvmPackages,
   pkg-config,
+  installShellFiles,
   elfutils,
   zlib,
   zstd,
@@ -28,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
     rustPlatform.bindgenHook
     protobuf
   ];
@@ -59,9 +62,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # which is not available in the sandbox
   doCheck = false;
 
-  # we don't need these
   postInstall = ''
+    # we don't need these
     rm $out/bin/{scx_arena_selftests,vmlinux_docify,xtask}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd scxtop \
+      --bash <($out/bin/scxtop generate-completions --shell bash) \
+      --fish <($out/bin/scxtop generate-completions --shell fish) \
+      --zsh <($out/bin/scxtop generate-completions --shell zsh)
+    installShellCompletion --cmd scx_flow \
+      --bash <($out/bin/scx_flow --completions bash) \
+      --fish <($out/bin/scx_flow --completions fish) \
+      --zsh <($out/bin/scx_flow --completions zsh)
   '';
 
   __structuredAttrs = true;
