From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 13:51:31 +0000
Message-ID: <428430.rc2232968691@nixpkgs.nixlore.dev>
In-Reply-To: <428430.rc2232065533@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev> <428430.rc2232065533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#discussion_r2232968691
X-GitHub-Login: alois31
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

Why are you doing `args.env or args` instead of `args.env`? See the comment below.
