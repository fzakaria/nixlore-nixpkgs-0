From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jarl: 0.5.0 -> 0.6.0-unstable-2026-08-30
Date: Fri, 02 Oct 2026 21:08:20 +0000
Message-ID: <561991.rc4169854041@nixpkgs.nixlore.dev>
In-Reply-To: <561991.rc4169087597@nixpkgs.nixlore.dev>
References: <561991@nixpkgs.nixlore.dev> <561991.rc4169087597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561991#discussion_r4169854041
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
> @@ -40,16 +42,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # but `installShellCompletion` only has support for Bash, Zsh and Fish at the moment.
>    postInstall = ''
> +    installShellCompletion --cmd jarl \
> +      --bash <(COMPLETE=bash $out/bin/jarl) \
> +      --fish <(COMPLETE=fish $out/bin/jarl) \
> +      --zsh <(COMPLETE=zsh $out/bin/jarl) \
> +
>      rm $out/bin/xtask_codegen

I think it's done. Couldn't test it though
