From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Wed, 15 Oct 2025 21:23:59 +0000
Message-ID: <442722.rc2433996679@nixpkgs.nixlore.dev>
In-Reply-To: <442722.rc2426170024@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.rc2426170024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2433996679
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1025,6 +1027,95 @@ optionalAttrs allowAliases aliases
> [...]
> +
> +              rawVim = mkOptionType {
> +                name = "rawVim";
> +                description = "raw vim";
> +                check = isVimType "raw";
> +              };
> +
> +              vimOr = other: either other rawVim;

Hmm, near as I can tell my past self stole the `vimOr` bit from `elixerOr`, which also doesn't have tests x-)

The `raw = format.lib.mkRaw "{arg1, arg2 -> arg1 - arg2}"` line from `pkgs/pkgs-lib/tests/formats.nix` seems to exercise the type checking for raw, but at the moment I'm running into skill issues on if/how to add further test conditions...  I.E. I ain't ignoring ya, I just not smort enough at this moment x-)
