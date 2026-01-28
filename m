From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.buildDunePackage: support fixed point args with `lib.extendMkDerivation`
Date: Wed, 28 Jan 2026 16:40:21 +0000
Message-ID: <446007.rc2737524050@nixpkgs.nixlore.dev>
In-Reply-To: <446007.rc2737450968@nixpkgs.nixlore.dev>
References: <446007@nixpkgs.nixlore.dev> <446007.rc2737450968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446007#discussion_r2737524050
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -8,82 +8,83 @@
> [...]
> -  ...
> -}@args:
> +lib.extendMkDerivation {
> +  constructDrv = stdenv.mkDerivation;
> +  excludeDrvArgNames = [
> +    "minimalOCamlVersion"
> +    "duneVersion"
> +  ];

I see. What about inheriting them in passthru similar to what the [python builder](https://github.com/NixOS/nixpkgs/blob/99970cfc1b8f572bd8ea6f2278f0497b853ed268/pkgs/development/interpreters/python/mk-python-derivation.nix#L414) does?
