From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: provide ISO file sources as passthru
Date: Fri, 29 May 2026 19:26:19 +0000
Message-ID: <525481.rc3326471024@nixpkgs.nixlore.dev>
In-Reply-To: <525481.rc3323479676@nixpkgs.nixlore.dev>
References: <525481@nixpkgs.nixlore.dev> <525481.rc3323479676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525481#discussion_r3326471024
X-GitHub-Login: Borgvall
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

Yes, my change is minimalist and only fixes my personal itch. I am new to contributing to Nixpkgs and I am likely do not have much time the next few weeks. So it is unlikely, I will do such refactoring short term.

@TLATER Are you willing to provide such a refactoring?

I also thought about splitting the ISO-files'  data in a distinct `ut1999-data` package, which should become a _runtime_ dependency of `ut1999` (by having symlinks inside the data package). The benefit would be, it would only be rebuilt, when `libarchive` changes. This would reduce the number of redownloads for all users, not only users editing their `system.extraDependencies`. Take this with a grain of salt and as optional.

@eliandoran As the second package maintainer your feedback would be appreciated.
