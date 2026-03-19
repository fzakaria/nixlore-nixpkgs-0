From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: split into two outputs (bin/lib)
Date: Thu, 19 Mar 2026 18:37:33 +0000
Message-ID: <500843.rc2961983977@nixpkgs.nixlore.dev>
In-Reply-To: <500843.patch.f250a20b5fdb@nixpkgs.nixlore.dev>
References: <500843@nixpkgs.nixlore.dev> <500843.patch.f250a20b5fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500843#discussion_r2961983977
X-GitHub-Login: tetov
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

```suggestion
    dune install --prefix="$bin" --libdir="$lib/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" nixtamal
```

adding -j for install doesn't seem necessary, it's not done in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/ocaml/dune.nix , and I cant find anything about parallellization of installs.
