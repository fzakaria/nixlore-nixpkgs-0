From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirth: init at 0-unstable-2026-05-28
Date: Tue, 16 Jun 2026 14:44:35 +0000
Message-ID: <531744.rc3421671383@nixpkgs.nixlore.dev>
In-Reply-To: <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
References: <531744@nixpkgs.nixlore.dev> <531744.patch.12b7e11d7b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531744#discussion_r3421671383
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirth/package.nix b/pkgs/by-name/mi/mirth/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +        --replace-fail "Linux -> 24u," "Linux -> running-arch Arch.ARM64 = if(16u, 24u),"
> +    ''}
> +
> +    substituteInPlace Makefile \
> +      --replace-fail "-O0" "-O1" \
> +      --replace-fail "CC=gcc \$(C99FLAGS)" "CC=${buildPackages.stdenv.cc.targetPrefix}cc \$(C99FLAGS)"
> +    echo "bin/mirth3: CC := ${stdenv.cc.targetPrefix}cc \$(C99FLAGS) -O2" >>Makefile
> +  '';

nit
```suggestion
  postPatch = ''
    # st_mode offset in struct stat differs by architecture on Linux glibc:
    # 16 on aarch64, 24 on x86_64. Without the substitution cross-compilation
    # worked, but real hardware & tests, Mirth failed to compile. Add aarch64
    # Linux struct stat offset handling, mirroring the existing macOS aarch64
    # pattern.
    ${lib.optionalString (with stdenv.buildPlatform; isAarch64 && isLinux) /* sh */ ''
      substituteInPlace bin/mirth0.c \
        --replace-fail "WRAP_I63(24LL);" "WRAP_I63(16LL);"
      substituteInPlace lib/std/world.mth \
        --replace-fail "Linux -> 24u," "Linux -> running-arch Arch.ARM64 = if(16u, 24u),"
    ''}

    # Replace hard-coded GCC with stdenv’s C compiler.
    # NOTE: newer GCC requires optimization level ≥1 to use fortity. -O1 is fast
    # enough as a default for the compiler stages.
    substituteInPlace Makefile \
      --replace-fail "-O0" "-O1" \
      --replace-fail "CC=gcc \$(C99FLAGS)" "CC=${buildPackages.stdenv.cc.targetPrefix}cc \$(C99FLAGS)"

    # Override the final binary, mirth3, with the target’s C compiler & -O2
    # optimization for distribution.
    echo "bin/mirth3: CC := ${stdenv.cc.targetPrefix}cc \$(C99FLAGS) -O2" >>Makefile
  '';
```
