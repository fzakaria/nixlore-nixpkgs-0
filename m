From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Mon, 16 Mar 2026 15:52:45 +0000
Message-ID: <485817.rc2941294941@nixpkgs.nixlore.dev>
In-Reply-To: <485817.rc2755533114@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev> <485817.rc2755533114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#discussion_r2941294941
X-GitHub-Login: sternenseemann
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

> @sternenseemann IIRC you had some ideas on how to approach this bootstrap?

I still have plans to clean up how the wrapper works, so that there's less special logic in generic-builder.nix, but that's unrelated pretty much.

I think there are basically three options:

1. Create a staged bootstrap system for haskellPackages like stdenv has. This is a big investment (especially since we should try to keep eval times manageable), but arguably the cleanest solution. There would also be some long term benefit since it would make it easier to start using `cabal-install` for package builds (if we ever want to do that). I don't think it's the best course of action right now (especially since we should make the scope implementation we currently have less weird first), but probably good to keep in mind? I don't think anything but stdenv has such a system in Nixpkgs, though.
2. Use `overrideScope` as @wolfgangwalther suggests. Should work perfectly fine.
3. Keep disabling test suites globally. Saves on redundant builds of the same packages.
