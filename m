From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: use `finalAttrs` everywhere, nixos/tests/kanidm: restore eval when calling `nixosTests.kanidm` directly
Date: Fri, 08 Aug 2025 12:52:53 +0000
Message-ID: <431869.rc2262894547@nixpkgs.nixlore.dev>
In-Reply-To: <431869.rc2261628897@nixpkgs.nixlore.dev>
References: <431869@nixpkgs.nixlore.dev> <431869.rc2261628897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431869#discussion_r2262894547
X-GitHub-Login: emilylange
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

You made me realize that I moved `versionUnderscored` from above `upgradeNote` to below that for now real reason. I amended that commit to drop the unnecessary ordering differences and new newlines.

I would still prefer to keep the change as is, with `versionUnderscored` now being a function, instead of moving the `let in` in the same commit. But I can add another commit that does just that, if you want. Or, you know, you say that you, as the maintainer, want it to be in the same commit, in which case I would do just that too :)
