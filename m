From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Tue, 03 Feb 2026 18:19:53 +0000
Message-ID: <485817.rc2760387831@nixpkgs.nixlore.dev>
In-Reply-To: <485817.rc2755533114@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev> <485817.rc2755533114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#discussion_r2760387831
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

> But you can easily force enable the external interpreter and hit the same thing in the native case, right?

Good point. Maybe `breakExternalInterpreterBootstrapCycle` or something?


> This only comes up in practice for us, because the external interpreter is enabled by default for cross only. 

That's true. Then what about moving the util to lib, and have configuration-foo files apply said util only on cross?

I think the actual fix is using iserv-proxy from a package set without tests or external interpreter, and make that available to the real package set (so you'd build `dontCheck network -> iserv-proxy -> network -> iserv-proxy`) but I don't know how to go about that.
