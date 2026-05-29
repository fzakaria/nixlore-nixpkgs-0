From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: provide ISO file sources as passthru
Date: Fri, 29 May 2026 09:38:54 +0000
Message-ID: <525481.rc3323479676@nixpkgs.nixlore.dev>
In-Reply-To: <525481.patch.e3e2d9323a23@nixpkgs.nixlore.dev>
References: <525481@nixpkgs.nixlore.dev> <525481.patch.e3e2d9323a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525481#discussion_r3323479676
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -43,15 +43,21 @@ let
>      # fat binary
>      aarch64-darwin = x86_64-darwin;
>    };
> +  # This upload of the game is officially sanctioned by OldUnreal (who has received permission from Epic Games to link to archive.org) and the UT99.org community
> +  # This is a copy of the original Unreal Tournament: Game of the Year Edition (also known as UT or UT99). The first ISO contains the base game.
> +  iso1 = fetchurl {

This works of course, but it continues to hide stuff behind a `let` block.

I haven't looked closely enough at the package, but I think it would be better to use the raw `fetchurl` derivations as `src` attributes and do the unpacking in an `unpackPhase` - that would allow for far more downstream flexibility by actually exposing the ISO sources.

You could then feasibly override them, e.g. if `archive.org` ends up being banned (or overloaded and made unsustainable by crawlers and energy prices...).

I *did* see the `srcs` binding, and I'm afraid this is more complex than I think, so feel free to just dismiss this, but I thought I'd say something since we seem to be adding more `let` bindings, while the original `runCommand` to extract instead of an `unpackPhase` seems kinda unorthodox to me and caused the need for this in the first place.
