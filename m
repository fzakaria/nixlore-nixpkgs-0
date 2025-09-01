From: "tphanir" <tphanir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 16:06:22 +0000
Message-ID: <439102.rc2314293488@nixpkgs.nixlore.dev>
In-Reply-To: <439102.rc2314005458@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev> <439102.rc2314005458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#discussion_r2314293488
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
outputs = [
    "out"
    "dev"
  ];
  . . . 

  configurePhase = ''
                ./configure --prefix=$out --with-gmp=${gmp}
        '';

  buildPhase = ''
                make
        '';

  installPhase = ''
                make DESTDIR=$out install

                mkdir -p $dev/include
        if [ -d $out/include ] && [ "$(ls -A $out/include)" ]; then
                cp -r $out/include/* $dev/include/
        fi

        mkdir -p $dev/lib
        if compgen -G "$out/lib/*.a" > /dev/null; then
                cp -r $out/lib/*.a $dev/lib/
        fi
        '';
```
```
result
└── nix
    └── store
        └── g27ccnkfhl3366lanfjgjyi3gdir2vdi-pbc-1.0.0
            ├── include
            │   └── pbc
            │       ├── pbc_a1_param.h
            │       ├── pbc_a_param.h
            │       ├── pbc_curve.h
            │       ├── pbc_d_param.h
            │       ├── pbc_e_param.h
            │       ├── pbc_field.h
            │       ├── pbc_fieldquadratic.h
            │       ├── pbc_f_param.h
            │       ├── pbc_fp.h
            │       ├── pbc_g_param.h
            │       ├── pbc.h
            │       ├── pbc_hilbert.h
            │       ├── pbc_i_param.h
            │       ├── pbc_memory.h
            │       ├── pbc_mnt.h
            │       ├── pbc_multiz.h
            │       ├── pbc_pairing.h
            │       ├── pbc_param.h
            │       ├── pbc_poly.h
            │       ├── pbc_random.h
            │       ├── pbc_singular.h
            │       ├── pbc_ternary_extension_field.h
            │       ├── pbc_test.h
            │       ├── pbc_utils.h
            │       ├── pbcxx.h
            │       └── pbc_z.h
            └── lib
                ├── libpbc.a
                ├── libpbc.la
                ├── libpbc.so -> libpbc.so.1.0.0
                ├── libpbc.so.1 -> libpbc.so.1.0.0
                └── libpbc.so.1.0.0

7 directories, 31 files

```
