From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: use `finalAttrs` everywhere, nixos/tests/kanidm: restore eval when calling `nixosTests.kanidm` directly
Date: Fri, 08 Aug 2025 13:21:46 +0000
Message-ID: <431869.rc2262965938@nixpkgs.nixlore.dev>
In-Reply-To: <431869.rc2261628897@nixpkgs.nixlore.dev>
References: <431869@nixpkgs.nixlore.dev> <431869.rc2261628897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431869#discussion_r2262965938
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
> @@ -35,38 +35,37 @@
> [...]
>      Please upgrade by verifying `kanidmd domain upgrade-check` and choosing the
>      next version with `services.kanidm.package = pkgs.kanidm_1_x;`
>  
>      See upgrade guide at https://kanidm.github.io/kanidm/master/server_updates.html
>    '';
> +
> +  versionUnderscored =
> +    finalAttrs: lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor finalAttrs.version);

My opinion is definitely not that strong here.

`v` does come after `u`, so maybe that's why you moved it? :) Either way, this looks good to me.
