From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-pre-push: fix shell completion generation
Date: Sat, 17 Oct 2026 02:47:08 +0000
Message-ID: <575097.patch.a3d5e8c4b2d2@nixpkgs.nixlore.dev>
In-Reply-To: <575097@nixpkgs.nixlore.dev>
References: <575097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575097/commits/a3d5e8c4b2d28bd6e3290f5a3b6b305a500cdb84
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable Typer shell autodetection so explicit shell arguments are used.

This fixes darwin builds. It also fixes fish and zsh completions on
linux where autodetection resulted in bash completions for all shells.
---
 pkgs/by-name/jj/jj-pre-push/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index 827117002602..10856878706a 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -40,6 +40,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # Generate completions for the requested shell instead of detecting the build shell.
+    export _TYPER_COMPLETE_TEST_DISABLE_SHELL_DETECTION=1
+
     installShellCompletion --cmd jj-pre-push \
       --bash <($out/bin/jj-pre-push --show-completion bash) \
       --fish <($out/bin/jj-pre-push --show-completion fish) \
