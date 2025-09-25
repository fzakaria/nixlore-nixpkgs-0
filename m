From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.buildDunePackage: support fixed point args with `lib.extendMkDerivation`
Date: Thu, 25 Sep 2025 11:55:57 +0000
Message-ID: <446007.rc2378839414@nixpkgs.nixlore.dev>
In-Reply-To: <446007.patch.73432f59e109@nixpkgs.nixlore.dev>
References: <446007@nixpkgs.nixlore.dev> <446007.patch.73432f59e109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446007#discussion_r2378839414
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -8,82 +8,83 @@
> [...]
>  
> -      nativeBuildInputs = [
> -        ocaml
> -        Dune
> -        findlib
> -      ]
> -      ++ nativeBuildInputs;
> +        checkPhase =

tried defaulting `doCheck` to true but some pkgs failed to build

might need to set it to false explicitly in those pkgs before defaulting this to true here
