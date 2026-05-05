From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped: Install shell completions
Date: Tue, 05 May 2026 07:36:13 +0000
Message-ID: <516591.r4226106231@nixpkgs.nixlore.dev>
In-Reply-To: <516591@nixpkgs.nixlore.dev>
References: <516591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516591#pullrequestreview-4226106231
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey and thanks for the PR! Nice to know there are completions now. I checked it out locally to see the files etc, and realized I'd prefer the following:
```diff
diff --git i/pkgs/by-name/te/tectonic-unwrapped/package.nix w/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 0d00e32a161b..68d0cd3f4d1e 100644
--- i/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ w/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -96,9 +96,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 dist/appimage/tectonic.svg -t $out/share/icons/hicolor/scalable/apps/
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    for shell in bash fish zsh; do
-      installShellCompletion --cmd nextonic --$shell <($out/bin/tectonic -X show shell-completions $shell)
-    done
+    installShellCompletion --cmd nextonic \
+      --bash <($out/bin/nextonic show shell-completions bash) \
+      --zsh <($out/bin/nextonic show shell-completions zsh) \
+      --fish <($out/bin/nextonic show shell-completions fish)
   '';
 
   checkFlags = [
```
I prefer to use `$out/bin/nextonic` directly - as it might subtract a small diff in the future, and more importantly, I like the fact we call `installShellCompletion` once, as in many other places through out Nixpkgs.
