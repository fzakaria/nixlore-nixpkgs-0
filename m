From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:09:41 +0000
Message-ID: <550073.rc3830897054@nixpkgs.nixlore.dev>
In-Reply-To: <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3830897054
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
> @@ -0,0 +1,963 @@
> [...]
> +                          load_from: {:tokenizers, "priv/native/libex_tokenizers"}
> +                  EOF
> +                ''
> +              ]
> +            );
> +
> +        beamPackages = beamPkgs // {
> +          buildMix =

I would strongly recommend using per-dep overrides in mixNixDeps to fix these issues rather than overriding buildMix itself globally.

Also, post https://github.com/NixOS/nixpkgs/pull/554005 this should be done with `overrideScope`. But again, I'd prefer to not see this done at all.
