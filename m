From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 18:03:34 +0000
Message-ID: <530947.rc3405329597@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401372301@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401372301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3405329597
X-GitHub-Login: acid-bong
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

prepending `runtimeInputs` to PATH doesn't make much sense, if an executable can be specified in `settings.formatter.XXX.command` directly. I think `mkFormatterModule` might help us here, and there are two ways i can see it being implemented: 
1. like in `treefmt-nix`: high-level settings under `programs` (which expose `enable :: Bool` and `package :: Derivation`), low-level settings under `settings.formatter`, and those programs can be populated with (pseudohaskell warning) `mapAttrsToList (k: v: v.package) . filterAttrs (k: v: v.enable) $ programs`, but will have to move to smth like `config.build.programs`
2. no schema changes: `mkFormatterModule` adds a package to `runtimeInputs`, but only its `meta.mainProgram` (if any) to `settings.formatter.XXX.command` directly, and command must not take store paths then
    - i thought of a modification of this that uses `attrNames settings.formatter`, but it won't work for namespaced packages without a top-level definition, like `perlPackages.PerlTidy` (luckily neither of them are used here, but just in case)
