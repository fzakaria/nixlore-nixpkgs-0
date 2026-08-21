From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:20:23 +0000
Message-ID: <550073.rc3830983716@nixpkgs.nixlore.dev>
In-Reply-To: <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3830983716
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,963 @@
> [...]
> +        # Explanation: those yarn assets are not real libraries,
> +        # they can only be built in bonfire-app.
> +        # Explanation(correctness): /src is used instead of .src to be sure to have any patch applied.
> +        (lib.concatMapStringsSep "\n" (dep: ''
> +          rm -rf deps/${dep}
> +          cp --no-preserve=mode -r \
> +            ${finalAttrs.mixNixDeps.${dep}}/src \
> +            deps/${dep}

why are we modifying `deps` ? What is wrong with the directory mixRelease assembled?
