From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Tue, 21 Jul 2026 21:07:25 +0000
Message-ID: <543351.rc3625713835@nixpkgs.nixlore.dev>
In-Reply-To: <543351.rc3610430320@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev> <543351.rc3610430320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#discussion_r3625713835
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

Yes, it has to, but it's better to set the input to `null` than filter the inputs.
