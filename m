From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: split into two outputs (bin/lib)
Date: Thu, 19 Mar 2026 17:23:07 +0000
Message-ID: <500843.rc2961565314@nixpkgs.nixlore.dev>
In-Reply-To: <500843.patch.f250a20b5fdb@nixpkgs.nixlore.dev>
References: <500843@nixpkgs.nixlore.dev> <500843.patch.f250a20b5fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500843#discussion_r2961565314
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -72,8 +78,20 @@ ocamlPackages.buildDunePackage (finalAttrs: {
> [...]
> +    "bin"
> +    "lib"
> +    "out"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib nixtamal

I mean like `dune install --prefix="$bin" --libdir="$lib/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" nixtamal`
