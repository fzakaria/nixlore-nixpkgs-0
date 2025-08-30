From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 13:08:01 +0000
Message-ID: <438559.rc2311935447@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2311930529@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2311930529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311935447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -87,6 +87,37 @@ let
>            "pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml"
>          ];
>  
> +        programs.nixf-diagnose.enable = true;
> +        settings.formatter.nixf-diagnose = {
> +          # In a first step, we disable variable lookup.

That one is a left-over before `--ignore` was introduced, there was a different setting used to disable a lot of rules related to variables. Should be dropped, yes.
