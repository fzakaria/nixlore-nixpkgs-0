From: "tphanir" <tphanir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 18:28:58 +0000
Message-ID: <439102.rc2314444258@nixpkgs.nixlore.dev>
In-Reply-To: <439102.rc2314005458@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev> <439102.rc2314005458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#discussion_r2314444258
X-GitHub-Login: tphanir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbc/package.nix b/pkgs/by-name/pb/pbc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "pbc";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://crypto.stanford.edu/pbc/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
> +  };
> +

```
{ lib
, stdenv
, fetchurl
, gmp
, flex
, bison
,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "pbc";
  version = "1.0.0";

  src = fetchurl {
    url = "https://crypto.stanford.edu/pbc/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
    hash = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
  };

  outputs = [
     "out"
    "dev"
  ];

  buildInputs = [
    gmp
  ];
  nativeBuildInputs = [
    bison
    flex
  ];

  strictDeps = true;

  env = {
    LEX = "flex";
    LEXLIB = "-lfl";
    ac_cv_lib_fl_yywrap = "yes";
  };

  meta = {
    description = "Pairing-based cryptography library by Stanford";
    homepage = "https://crypto.stanford.edu/pbc/";
    license = with lib.licenses; [
      lgpl3Only
      asl20
    ];
    maintainers = with lib.maintainers; [ tphanir ];
    platforms = lib.platforms.unix;
  };
})
```

Running nix-build -A pbc is giving me this alone 
```

[nix-shell:~/nixpkgs]$ tree result*
result
└── lib
    ├── libpbc.la
    ├── libpbc.so -> libpbc.so.1.0.0
    ├── libpbc.so.1 -> libpbc.so.1.0.0
    └── libpbc.so.1.0.0

2 directories, 4 files

[nix-shell:~/nixpkgs]$ 

```
