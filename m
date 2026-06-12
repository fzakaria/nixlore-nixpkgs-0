From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:26:48 +0000
Message-ID: <530947.rc3404773285@nixpkgs.nixlore.dev>
In-Reply-To: <530947.patch.d1d493404142@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.patch.d1d493404142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3404773285
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -28,15 +28,17 @@ let
> [...]
> -    # See CONTRIBUTING.md
> -    nixpkgs-reviewFull
> -    # Command-line utility for working with GitHub
> -    # Used by nixpkgs-review to fetch eval results
> -    gh
> -  ];
> +  packages =
> +    with pkgs;

If we're now mixing items from `pkgs` and items from scope (`fmt.pkg`), can we use that as an excuse to drop the `with pkgs`?
