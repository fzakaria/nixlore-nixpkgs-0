From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Tue, 24 Mar 2026 13:18:48 +0000
Message-ID: <502579.rc2981517726@nixpkgs.nixlore.dev>
In-Reply-To: <502579.rc2981354066@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.rc2981354066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r2981517726
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -713,8 +714,10 @@ lib.fix (
> [...]
>          mkdir -p $packageConfDir
>  
> -        setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
> -        configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
> +        setupCompileFlags=(${concatStringsSep " " setupCompileFlags})
> +        configureFlags=(${concatStringsSep " " defaultConfigureFlags} ${concatStringsSep " " configureFlags})
> +        buildFlags=(${concatStringsSep " " buildFlags})
> +        checkFlags=(${concatStringsSep " " checkFlags})

I had a previous implementation where I included a `map (f: ''"f"'') flags` that should take care of that, but it didn't seem necessary in the current state of nixpkgs so I left it out to minimize the diff, but would you consider that an improvement?

`escapeShellArg` unfortunately didn't work, because the `setupCompileFlags` may contain `"-package-db=$setupPackageConfDir"` which should be expanded, not escaped.
