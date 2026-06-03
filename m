From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: fix Paths_ references on aarch64-darwin
Date: Wed, 03 Jun 2026 22:03:29 +0000
Message-ID: <526202.rc3352198882@nixpkgs.nixlore.dev>
In-Reply-To: <526202.rc3346808713@nixpkgs.nixlore.dev>
References: <526202@nixpkgs.nixlore.dev> <526202.rc3346808713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526202#discussion_r3352198882
X-GitHub-Login: erics118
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

Thanks! I switched the `remove-references-to` to `configuration-darwin.nix`, but kept the `justStaticExecutables` where it is.

The linked issue mentioned that `justStaticExecutables` was disabled for this package, among others, so I think its appropriate to add it back.
