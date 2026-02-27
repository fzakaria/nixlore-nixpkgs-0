From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: rust: Make rustcTargetSpec the primary entrypoint
Date: Fri, 27 Feb 2026 05:38:04 +0000
Message-ID: <446668.rc2862621107@nixpkgs.nixlore.dev>
In-Reply-To: <446668.rc2858717634@nixpkgs.nixlore.dev>
References: <446668@nixpkgs.nixlore.dev> <446668.rc2858717634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446668#discussion_r2862621107
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -502,28 +508,28 @@ let
> [...]
> +                builtins.toFile (rust.rustcTarget or inferred + ".json") (toJSON rust.platform)
>                else
> -                final.rust.rustcTarget
> +                args.rust.rustcTarget or inferred
>              );
>  
> +          # Do not use rustcTarget. Use rustcTargetSpec or cargoShortTarget.
> +          # FIXME: Remove all in-tree usages

and deprecate.

I was gonna make a list of things to deprecate but `grep TODO lib/systems/default.nix` is good enough. And the next step is slapping warnings on everything and fix everything in-tree.
