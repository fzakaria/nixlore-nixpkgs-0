From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Tue, 17 Mar 2026 10:27:07 +0000
Message-ID: <485817.rc2945787327@nixpkgs.nixlore.dev>
In-Reply-To: <485817.patch.b388850ca4cf@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev> <485817.patch.b388850ca4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#discussion_r2945787327
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2230,21 +2230,24 @@ builtins.intersectAttrs super {
> [...]
> +      breakExternalInterpreterBootstrapCycle = overrideCabal {
> +        doCheck = false;
> +        enableExternalInterpreter = false;
> +      };
> +      overlay = lib.mapAttrs (
> +        _: pkg:
> +        if (pkg ? isHaskellLibrary) then
> +          (builtins.trace (pkg.pname) (breakExternalInterpreterBootstrapCycle pkg))

Let's remove the trace before merge, right?
