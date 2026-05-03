From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Sun, 03 May 2026 10:37:04 +0000
Message-ID: <502579.rc3177979997@nixpkgs.nixlore.dev>
In-Reply-To: <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r3177979997
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -817,8 +849,10 @@ lib.fix (
> [...]
>        # package specifies `hardeningDisable`.
>        hardeningDisable =
> -        lib.optionals (args ? hardeningDisable) hardeningDisable
> -        ++ lib.optional (ghc.isHaLVM or false) "all";
> +        optionals (args ? hardeningDisable) hardeningDisable
> +        ++ optionals (ghc.isHaLVM or false) [
> +          "all"
> +        ];

And for `hardeningDisable` as well.
