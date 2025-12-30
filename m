From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytensor: fix test_tri_nonconcrete failure with JAX 0.8.2
Date: Tue, 30 Dec 2025 04:32:59 +0000
Message-ID: <475211.rc2652194564@nixpkgs.nixlore.dev>
In-Reply-To: <475211.rc2652189953@nixpkgs.nixlore.dev>
References: <475211@nixpkgs.nixlore.dev> <475211.rc2652189953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475211#discussion_r2652194564
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
> @@ -80,10 +80,15 @@ buildPythonPackage rec {
> [...]
>    preCheck = ''
> +    mkdir -p $HOME/.pytensor
>      rm -rf pytensor
>    '';
>  
> -  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
> +  disabledTests = [
> +    # TypeError: Shapes must be 1D sequences of concrete values of integer type

yeah its possible, i'll have a closer look,  there are over 2000+ tests that do pass, so even if it's dependency issue, should be small impact
