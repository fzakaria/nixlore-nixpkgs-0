From: "ndonfris" <ndonfris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Fri, 10 Oct 2025 05:55:25 +0000
Message-ID: <446470.rc2418572813@nixpkgs.nixlore.dev>
In-Reply-To: <446470.patch.2ff2f48c5a78@nixpkgs.nixlore.dev>
References: <446470@nixpkgs.nixlore.dev> <446470.patch.2ff2f48c5a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446470#discussion_r2418572813
X-GitHub-Login: ndonfris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -39,32 +39,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>          ]
>        }"
> 
> +    # Rather than going through the build step for completions, we trigger it
> +    # ourselves
>      ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
>        installShellCompletion --cmd fish-lsp \
>          --fish <($out/bin/fish-lsp complete --fish)

[![nitpick(non-blocking)](https://img.shields.io/badge/nitpick-non--blocking-9CA3AF?labelColor=F59E0B)](https://pullpo.io/cc?l=nitpick&d=non-blocking)
`--fish` flag at end of `fish-lsp complete` command hasn't been required since very early releases.
```diff
-        --fish <($out/bin/fish-lsp complete --fish)
+        --fish <($out/bin/fish-lsp complete)
```
Otherwise, this looks like it should work, but if the completions are still not correctly being installed then maybe use `$out/share/fish-lsp/dist/fish-lsp complete`
