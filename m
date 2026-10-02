From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jarl: 0.5.0 -> 0.6.0-unstable-2026-08-30
Date: Fri, 02 Oct 2026 22:39:12 +0000
Message-ID: <561991.rc4170408823@nixpkgs.nixlore.dev>
In-Reply-To: <561991.patch.466eea70787e@nixpkgs.nixlore.dev>
References: <561991@nixpkgs.nixlore.dev> <561991.patch.466eea70787e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561991#discussion_r4170408823
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
> @@ -40,16 +43,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # TODO: Upstream also provides Elvish and PowerShell completions,
> +  # but `installShellCompletion` only has support for Bash, Zsh and Fish at the moment.
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd jarl \
> +      --bash <(COMPLETE=bash $out/bin/jarl) \
> +      --fish <(COMPLETE=fish $out/bin/jarl) \
> +      --zsh <(COMPLETE=zsh $out/bin/jarl) \
> +

The line below is now also gated by the condition, consider:
```suggestion
  '' + ''
```
