From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 19:47:55 +0000
Message-ID: <514876.rc3210967808@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3210967808
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    onetbb
> +    python3
> +    readline
> +    singular
> +    texinfo
> +    time
> +    topcom
> +    xz

```suggestion
    blas
    boehmgc
    boost
    cddlib
    eigen
    fflas-ffpack
    flint
    frobby
    gdbm
    givaro
    glpk
    gtest
    icu
    libffi
    libxml2
    libz
    mathic
    mathicgb
    memtailor
    mpfi
    mpfr
    mpsolve
    msolve
    nauty
    ntl
    normaliz
    onetbb
    python3
    readline
    singular
    xz
```

I see a few things to change / drop from here.

### `openblasCompat` -> `blas`
Packages should depend on the generic `blas` so users can override the BLAS implementation used across all of Nixpkgs. (The default provider is `openblasCompat`.)
See https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack.

### `coinmp`, `coin-utils`, `jansson`, `ncurses`, `openssl`, `time` -> drop (?)
Where are these needed? (Are they macOS related?)

### `gfortran` -> drop
Like most compilers, this is only needed in `nativeBuildInputs`.

### `texinfo` -> drop
Likewise, this is not linked against but rather provides binaries executed during the build.

### `_4ti2`, `cohomcalg`, `csdp`, `gfan`, `icu`, `lrs`, `topcom` -> drop
As far as I can tell, these are no linked against; it's enough to use them in the `wrapProgram` step further down.

### `libffi` -> add
Needed by `ForeignFunctions.m2`.
