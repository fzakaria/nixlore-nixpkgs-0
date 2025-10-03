From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:22:43 +0000
Message-ID: <437723.rc2402919606@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.04512dc6909d@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.04512dc6909d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402919606
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
> @@ -0,0 +1,484 @@
> [...]
> +        license =
> +          if meta ? license then
> +            lib.toList meta.license
> +          else if finalAttrs.passthru.redistName == "cuda" then
> +            [ licenses.nvidiaCudaRedist ]
> +          else
> +            [ licenses.nvidiaCuda ];
> +        teams = meta.teams or [ ] ++ [ teams.cuda ];

Make sure teams aren't specified in the redist packages with teams.cuda so we don't end up with double entries for the team.
