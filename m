From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: fix Paths_ references on aarch64-darwin
Date: Wed, 03 Jun 2026 07:53:33 +0000
Message-ID: <526202.rc3346808713@nixpkgs.nixlore.dev>
In-Reply-To: <526202@nixpkgs.nixlore.dev>
References: <526202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526202#discussion_r3346808713
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1641,9 +1641,12 @@ builtins.intersectAttrs super {
> [...]
> -  # hadolint enables static linking by default in the cabal file, so we have to explicitly disable it.
> -  # https://github.com/hadolint/hadolint/commit/e1305042c62d52c2af4d77cdce5d62f6a0a3ce7b
> -  hadolint = disableCabalFlag "static" super.hadolint;
> +  # Remove references to other libraries on aarch64-darwin
> +  hadolint = overrideCabal (drv: {
> +    postInstall = drv.postInstall or "" + ''
> +      remove-references-to -t ${self.ShellCheck} "$out/bin/hadolint"
> +    '';

The removal of references is darwin specific, so I guess it should be in `configuration-darwin`?

Not sure whether `justStaticExecutables` is useful here for linux, too - if so, it could be kept in here.
