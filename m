From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 13:49:21 +0000
Message-ID: <428430.rc2232966564@nixpkgs.nixlore.dev>
In-Reply-To: <428430.rc2232065533@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev> <428430.rc2232065533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#discussion_r2232966564
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -135,10 +135,10 @@ rec {
>            else
>              (mkDerivationSuper args).overrideAttrs (
>                args:
> -              if args ? env.NIX_CFLAGS_LINK then
> +              if (args.__structuredAttrs or false) || (args ? env.NIX_CFLAGS_LINK) then

I'm sorry I don't understand
