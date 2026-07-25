From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutefetch: init at 3.3.0
Date: Sat, 25 Jul 2026 20:46:42 +0000
Message-ID: <543971.rc3651001718@nixpkgs.nixlore.dev>
In-Reply-To: <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
References: <543971@nixpkgs.nixlore.dev> <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543971#discussion_r3651001718
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutefetch/package.nix b/pkgs/by-name/cu/cutefetch/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cp cutefetch "$out/bin/cutefetch"
> +    chmod +x "$out/bin/cutefetch"
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/cutefetch" \
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}${lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''

```suggestion
      --prefix PATH : ${
        lib.makeBinPath ([
          coreutils
          findutils
          gawk
          gnugrep
          gnused
          ncurses
          procps
        ]
        ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
          xdpyinfo
          xprop
        ])
      }${lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
```
Taken from the [Nixpkgs manual](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#ssec-stdenv-dependencies-overview),
>Add dependencies to buildInputs if they will end up copied or linked into the final output or otherwise used at runtime:
>- libraries used by compilers, for example zlib,
>- interpreters needed by [patchShebangs](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#patch-shebangs.sh) for scripts which are installed, which can be the case for e.g. perl

The associated executables don't have to be `buildInputs`- they're just needed for making the script here.
