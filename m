From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Thu, 23 Oct 2025 09:07:34 +0000
Message-ID: <445672.rc2454441218@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2454441218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,81 @@
> [...]
> +    # TODO: grab host iserv-proxy from the "original" package set without TH support, then have host TH support on the "real" package set.
> +    iservProxyDependency =
> +      pname:
> +      builtins.elem pname [
> +        "iserv-proxy"
> +        "libiserv"
> +        "network"
> +      ];

I think I commented that earlier - let's remove this from here and instead add overrides for these packages in.. let's say `configuration-nix.nix`, forcing `externalInterpreterTemplateHaskell = false`.
