From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootdev-cli : 1.24.0 -> 1.26.0
Date: Tue, 10 Mar 2026 09:56:15 +0000
Message-ID: <498487.c4030109782@nixpkgs.nixlore.dev>
In-Reply-To: <498487@nixpkgs.nixlore.dev>
References: <498487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498487#issuecomment-4030109782
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a race condition where `bootdev completion` creates `$HOME/.bootdev.yaml` for the duration of the process, and fails if it exists. The shell completions get generated in parallel so sometimes it just fails. Doing it sequentially seems to fix it
```diff
diff --git a/pkgs/by-name/bo/bootdev-cli/package.nix b/pkgs/by-name/bo/bootdev-cli/package.nix
index e3f5512dd761..277ef1fae792 100644
--- a/pkgs/by-name/bo/bootdev-cli/package.nix
+++ b/pkgs/by-name/bo/bootdev-cli/package.nix
@@ -33,10 +33,9 @@ buildGoModule (finalAttrs: {
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd bootdev \
-      --bash <($out/bin/bootdev completion bash) \
-      --zsh <($out/bin/bootdev completion zsh) \
-      --fish <($out/bin/bootdev completion fish)
+    for shell in bash zsh fish; do
+      installShellCompletion --cmd bootdev --"$shell" <($out/bin/bootdev completion "$shell")
+    done
   '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
```
