From: "Hongri Cui" <hongri.cui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: install per-agent integration assets into share/herdr/integrations
Date: Sat, 26 Sep 2026 04:44:45 +0000
Message-ID: <567056.patch.98c9aefa0632@nixpkgs.nixlore.dev>
In-Reply-To: <567056@nixpkgs.nixlore.dev>
References: <567056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567056/commits/98c9aefa063251fec86eb8f2cf810182341fb7da
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

herdr embeds its per-agent hook/plugin sources in the binary, so
`herdr integration install <agent>` works, but it never exports them as
files. That leaves no declarative way to use an integration: the supported
flow copies a generated hook into an agent's config directory, which cannot
be a read-only store symlink, so a Nix-managed home either writes a mutable
file behind Nix's back or re-runs `herdr integration install` after every
herdr upgrade (and silently drifts otherwise).

Install `src/integration/assets` into `$out/share/herdr/integrations` so an
integration can be linked from the store. `herdr integration status`
follows symlinks and reads the HERDR_INTEGRATION_VERSION marker from the
linked file, so a linked integration still reports as current and stays
coupled to the package.

The copy must use the relative `src/integration/assets` (the unpacked,
`u+w` build tree) rather than `${finalAttrs.src}`: the store copy is
read-only, which makes the following `find -delete` fail with
`Permission denied`.

This mirrors the identical postInstall step in numtide/llm-agents.nix's
herdr recipe; the resulting tree is byte-identical to theirs.

Assisted-by: Pi (deepseek-v4.1-flash)
---
 pkgs/by-name/he/herdr/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index 2eec41bcc6d1..9eeb4c8a8e43 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -75,12 +75,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
   '';
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd herdr \
-      --bash <("$out/bin/herdr" completion bash) \
-      --fish <("$out/bin/herdr" completion fish) \
-      --zsh <("$out/bin/herdr" completion zsh)
-  '';
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd herdr \
+        --bash <("$out/bin/herdr" completion bash) \
+        --fish <("$out/bin/herdr" completion fish) \
+        --zsh <("$out/bin/herdr" completion zsh)
+    ''
+    # Ship the per-agent hook/plugin sources so integrations can be wired up
+    # declaratively (e.g. home-manager) instead of running
+    # `herdr integration install <agent>`.
+    + ''
+      install -d "$out/share/herdr"
+      cp -r src/integration/assets "$out/share/herdr/integrations"
+      find "$out/share/herdr/integrations" -name '*.test.ts' -delete
+    '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
