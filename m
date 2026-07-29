From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{cached-property,py-evm,web3}: fix Python 3.14 build
Date: Wed, 29 Jul 2026 09:56:30 +0000
Message-ID: <547026.rc3673036726@nixpkgs.nixlore.dev>
In-Reply-To: <547026.rc3672865767@nixpkgs.nixlore.dev>
References: <547026@nixpkgs.nixlore.dev> <547026.rc3672865767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547026#discussion_r3673036726
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cached-property/default.nix b/pkgs/development/python-modules/cached-property/default.nix
> @@ -19,6 +20,15 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # fix Python 3.14, replace deprecated asyncio.iscoroutinefunction
> +    # https://github.com/pydanny/cached-property/pull/359
> +    (fetchpatch {
> +      url = "https://github.com/pydanny/cached-property/commit/cb1f82b160e053819f41c87fcb41a48d4d44b0ea.patch";
> +      hash = "sha256-hd2LB/XBIWuw2q6t2yiZF30Eb+LrPzPNuBhrB5oI5U8=";
> +    })

vendored in 08bd388e4a52c1a77b9703687a05ccdd68c767ab
