From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Sun, 19 Jul 2026 11:08:23 +0000
Message-ID: <543351.rc3610430320@nixpkgs.nixlore.dev>
In-Reply-To: <543351.patch.a8a9d12bac0d@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev> <543351.patch.a8a9d12bac0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#discussion_r3610430320
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2042,14 +2042,29 @@ with haskellLib;
> [...]
> +  darcs =
> +    overrideCabal
> +      (drv: {
> +        # fgl isn’t used; removing it avoids Template Haskell & its
> +        # cross-compilation failures.
> +        #
> +        # See: https://hub.darcs.net/darcs/darcs-reviewed/patch/3a8e57ef9fed776f62a3538f8842b6593546e368
> +        libraryHaskellDepends = builtins.filter (x: x.pname or "" != "fgl") drv.libraryHaskellDepends;

Better option is to use `super.darcs.override { fgl = null; }` as a base for the override.
