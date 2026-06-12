From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:25:28 +0000
Message-ID: <530947.rc3404766321@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401372301@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401372301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3404766321
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -28,15 +28,17 @@ let
> [...]
> +      nixpkgs-reviewFull
> +      # Command-line utility for working with GitHub
> +      # Used by nixpkgs-review to fetch eval results
> +      gh
> +      # treefmt wrapper
> +      fmt.pkg
> +    ]
> +    ++ fmt.runtimeInputs;

If we're exclusively using `lib.getExe` instead of using the `runtimeInputs` option to put packages on treefmt's PATH, then this will be an empty list.

If we have no plans to use it, there's no reason to propagate it here.

There's also the debate of whether we'd even _want_ to expose the underlying formatters, or if users should be "forced" to use `treefmt` itself.
