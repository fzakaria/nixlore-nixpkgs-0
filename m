From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 20:09:30 +0000
Message-ID: <514876.rc3211064886@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3211064886
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    msolve
> +    nauty
> +    normaliz
> +    pkg-config
> +    python3
> +    texinfo
> +    topcom
> +    which

```suggestion
    autoreconfHook
    bison
    flex
    gdbm
    gfortran
    makeWrapper
    pkg-config
    texinfo
    which
    
    # FIXME: The configure script expects these in $PATH
    _4ti2
    cohomcalg
    csdp
    gfan
    lrs
    msolve
    nauty
    normaliz
    topcom
```

### `gtest` -> drop
Like most libraries, we don't need `gtest` here.

### `_4ti2`, `cohomcalg`, `csdp`, `gfan`, `lrs`, `msolve`, `nauty`, `normaliz`, `topcom` -> :/
It's a bit annoying that these provide binaries needed only at runtime but the configure script wants them to be in `$PATH`. I tried adding
```
  configureFlagsArray = [
    "--with-unbuilt-programs=4ti2 cohomcalg csdp gfan lrslib msolve nauty topcom"
  ];
```
but even then it still decides it needs to build `cddlib` ([via `gfan`](https://github.com/Macaulay2/M2/blob/release-1.25.11/M2/configure.ac#L1016)), and `normaliz`, since it is not supported by the `--with-unbuilt-programs` flag.

### `python3` -> drop
This is not entirely relevant since there is no hope of cross compiling Macaulay2 for the time being, but here goes:
The configure script only uses the `python3` binary to figure out where the Python headers and shared library are. So we don't want to be calling the build platform's `python3`, but rather the host platform's `python3`.
So drop `python3` here and pass `PYTHON_BIN` directly to the configure script.
