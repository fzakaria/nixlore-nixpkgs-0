From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qogir-cursors-recolored: init at 2023-10-03
Date: Sat, 09 Aug 2025 19:57:45 +0000
Message-ID: <432246.rc2264946433@nixpkgs.nixlore.dev>
In-Reply-To: <432246.rc2264708834@nixpkgs.nixlore.dev>
References: <432246@nixpkgs.nixlore.dev> <432246.rc2264708834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432246#discussion_r2264946433
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qogir-cursors-recolored/package.nix b/pkgs/by-name/qo/qogir-cursors-recolored/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  lib.checkListOfEnum
> +  "${pname}: gruvbox color variants"
> +  availableColorVariants.Gruvbox
> +  gruvboxColorVariants
> +  lib.checkListOfEnum
> +  "${pname}: original color variants"
> +  availableColorVariants.Original
> +  originalColorVariants

To be honest I didnt really know what this bit was for - the vast majority of this whole PR is just an adaptation of https://github.com/TeddyBearKilla/Qogir-Cursors-Recolored. What were you thinking for how to fix this? lib.asserts.assertEachOneOf seems to do basically the same thing with the ordering of inputs slightly different (unless i'm misunderstanding) so it seems like it would be just the same length.

I thought of doing some function where we zip the \*variants and available\*variants lists into some list of lists (or attrsets containing both) and then mapping the check over that list which contains them, kinda pseudo `map variant: (eachOneOf variant.inputVariants variant.availableVariants) [<list of attrsets containing inputvariants and availablevariants goes here...>]` - but this feels like overengineering it a little, maybe i'm wrong?
