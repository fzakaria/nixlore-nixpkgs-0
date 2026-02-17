From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Tue, 17 Feb 2026 20:15:17 +0000
Message-ID: <485817.rc2818880717@nixpkgs.nixlore.dev>
In-Reply-To: <485817.rc2755533114@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev> <485817.rc2755533114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#discussion_r2818880717
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
> @@ -6,6 +6,16 @@ in
>  
>  with haskellLib;
>  
> +let
> +  # Avoid a cycle by disabling tests and the external interpreter for packages that are dependencies of iserv-proxy.
> +  # These in particular can't rely on template haskell for cross-compilation anyway as they can't rely on iserv-proxy.
> +  # Also disable tests during iserv-proxy bootstrap since test packages tend to rely on TH for discovering test cases
> +  breakCrossCycle = lib.flip lib.pipe [

> rather than overriding only the haskell closure of iserv-proxy, we're overriding all haskell deps and throwing them into the overlay.

I don't think that's true. Due to lazy evaluation, we only really override the dependencies that will be used for the build of iserv-proxy, so that should be fine.

I don't think it will work as is for the windows build, though - the *added* dependencies in that case will not be taken from the same closure, so won't have these changes applied. Did you test that already?
