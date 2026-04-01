From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:26:00 +0000
Message-ID: <504524.rc3022849249@nixpkgs.nixlore.dev>
In-Reply-To: <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev> <504524.patch.39e2043f5112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#discussion_r3022849249
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbase91/package.nix b/pkgs/by-name/li/libbase91/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    clang -O2 -fPIC -shared -o libbase91.so base91.c
> +    clang -O2 -c base91.c -o base91.o
> +    llvm-ar crs libbase91.a base91.o
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib $out/include
> +    cp libbase91.so libbase91.a $out/lib/

This derivation hardcodes ELF-specific output (libbase91.so) and uses `clang -shared`, but `meta.platforms = lib.platforms.unix` includes Darwin where shared libraries are `.dylib` and `-shared` is not the right flag. Either restrict platforms to ELF targets (e.g., linux) or make the build/install name and linker flags conditional on `stdenv.hostPlatform` (Darwin/ELF/BSD).
```suggestion
    libname=${if stdenv.hostPlatform.isDarwin then "libbase91.dylib" else "libbase91.so"}
    clang -O2 -fPIC ${if stdenv.hostPlatform.isDarwin then "-dynamiclib" else "-shared"} -o "$libname" base91.c
    clang -O2 -c base91.c -o base91.o
    llvm-ar crs libbase91.a base91.o
  '';

  installPhase = ''
    libname=${if stdenv.hostPlatform.isDarwin then "libbase91.dylib" else "libbase91.so"}
    mkdir -p $out/lib $out/include
    cp "$libname" libbase91.a $out/lib/
```
