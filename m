From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Mon, 02 Feb 2026 17:44:12 +0000
Message-ID: <485817.rc2755533114@nixpkgs.nixlore.dev>
In-Reply-To: <485817.patch.b388850ca4cf@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev> <485817.patch.b388850ca4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#discussion_r2755533114
X-GitHub-Login: alexfmpe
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

I don't like duplicating this non-trivial logic. Maybe we instead ought to move the overrides to configuration-nix.nix gated behind a `isWindows` ? 
That'd be more correct anyway since native windows build wouldn't need this (not that we currently have that)
