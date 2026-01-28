From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.buildDunePackage: support fixed point args with `lib.extendMkDerivation`
Date: Wed, 28 Jan 2026 16:30:23 +0000
Message-ID: <446007.rc2737477129@nixpkgs.nixlore.dev>
In-Reply-To: <446007.rc2737450968@nixpkgs.nixlore.dev>
References: <446007@nixpkgs.nixlore.dev> <446007.rc2737450968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446007#discussion_r2737477129
X-GitHub-Login: vbgl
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

Yes. This is meta-data that MUST NOT affect the hash.
