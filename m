From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cnvkit: fix build error and failing tests
Date: Wed, 06 Aug 2025 10:03:00 +0000
Message-ID: <431215.rc2256659393@nixpkgs.nixlore.dev>
In-Reply-To: <431215.patch.d63981ee5651@nixpkgs.nixlore.dev>
References: <431215@nixpkgs.nixlore.dev> <431215.patch.d63981ee5651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431215#discussion_r2256659393
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
> @@ -47,10 +47,31 @@ buildPythonPackage rec {
> [...]
> +
> +    substituteInPlace cnvlib/segmentation/__init__.py \
> +      --replace-fail 'rscript_path="Rscript"' 'rscript_path="${R}/bin/Rscript"'
> +
> +    substituteInPlace cnvlib/commands.py \
> +      --replace-fail 'default="Rscript"' 'default="${R}/bin/Rscript"'
> +
>    '';

```suggestion
  ];

postPatch =
let
  rscript = lib.getExe' R "Rscript";
in
  # Numpy 2 compatibility
  ''
    substituteInPlace skgenome/intersect.py \
      --replace-fail "np.string_" "np.bytes_"
  ''
  # Patch shebang lines in R scripts
  + ''
    substituteInPlace cnvlib/segmentation/flasso.py \
      --replace-fail "#!/usr/bin/env Rscript" "#!${rscript}"

    substituteInPlace cnvlib/segmentation/cbs.py \
      --replace-fail "#!/usr/bin/env Rscript" "#!${rscript}"

    substituteInPlace cnvlib/segmentation/__init__.py \
      --replace-fail 'rscript_path="Rscript"' 'rscript_path="${rscript}"'

    substituteInPlace cnvlib/commands.py \
      --replace-fail 'default="Rscript"' 'default="${rscript}"'

 '';
```
Cosmetic suggestion
