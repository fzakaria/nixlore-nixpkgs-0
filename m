From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Mon, 13 Oct 2025 12:48:58 +0000
Message-ID: <442722.rc2426255180@nixpkgs.nixlore.dev>
In-Reply-To: <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2426255180
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1025,6 +1027,95 @@ optionalAttrs allowAliases aliases
> [...]
> +              };
> +
> +              vimOr = other: either other rawVim;
> +            in
> +            {
> +              inherit rawVim vimOr;
> +            }
> +            // mapAttrs (_name: type: vimOr type) types;

This creates a copy of every single type in `lib.types`, `either`-ed with `rawVim` right?

So far, the other formats have been fine with just having module creators set `freeformType = module.type`, but that's probably due to low usage of the format-specific lib functions. However, I think it would be nice if we could find a better solution for this, not needing module creators to remember to use the format specific types for entire submodules. Would you be fine with leaving this out for now, and we can create an issue to discuss a better solution?

@Stunkymonkey you might want to have a look at this one as well.
