From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] guile: Clean up derivations, make a generic guile builder
Date: Tue, 04 Nov 2025 17:37:25 +0000
Message-ID: <447898.rc2491488502@nixpkgs.nixlore.dev>
In-Reply-To: <447898.rc2491251022@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev> <447898.rc2491251022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898#discussion_r2491488502
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.0/default.nix b/pkgs/development/interpreters/guile/2.0/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ./filter-mkostemp-darwin.patch
> +  ];
> +
> +  depsBuildBuild = lib.optional (
> +    stdenv.hostPlatform != stdenv.buildPlatform
> +  ) pkgsBuildBuild.guile_2_0;
> +
> +  enableParallelBuilding = true;

That is mainly copied from the previous setup, but my guess is reproducibility.
