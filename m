From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Add info output + add myself as maintainer
Date: Thu, 10 Dec 2026 11:35:57 +0000
Message-ID: <487343.rc4871645905@nixpkgs.nixlore.dev>
In-Reply-To: <487343.patch.3aff3fac2d6f@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev> <487343.patch.3aff3fac2d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343#discussion_r4871645905
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210113557.aYcuoCtwHqRk6BtrbEc9LGcV5dZfj3HHzQj5PkNjTQ8@z>

> diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
> @@ -121,12 +128,17 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  installTargets = [
> +    "install"
> +    "install-info"


## Bug: Cross-compilation fails because the `info` output is never created

When cross-compiling (`!stdenv.buildPlatform.canExecute stdenv.hostPlatform`), the package sets:

```nix
makeFlags = [ "-C src" ];
```

However, `stdenv`'s `installPhase` also passes `makeFlags` to `make`. As a result, the install command becomes:

```sh
make -C src install install-info
```

`src/Makefile` has an empty `install-info-am` target and never touches `$(infodir)` (`$info/share/info`), so `$info` is never created. Because Nix requires every path declared in `outputs` to exist at the end of the build, cross-compilation fails with an error like:

```text
error: builder for '...-gnuplot-6.0.6.drv' failed to produce output path for output 'info' at '...-gnuplot-6.0.6-info'
```

### Suggested fix

The `info` target in `docs/Makefile` (`gnuplot.texi` -> `gnuplot.info` -> `install-info`) only reads static source files (`docs/doc2texi.el`, `docs/gnuplot.doc`, and `term/*.trm`) and only runs build-platform tools (`emacs -batch` and `makeinfo`), without executing any host binaries. Moreover, `docs/Makefile` is the only subdirectory with a non-empty `install-info` target.

Therefore, instead of using `installTargets` (which is affected by `makeFlags = [ "-C src" ]` when cross-compiling), we can build and install the info manual directly via `make -C docs` so that both native and cross builds produce the real `info` output:

```nix
  postBuild = ''
    make -C docs info
  '';

  # binary wrappers don't support --run
  postInstall = ''
    make -C docs install-info
  ''
  + lib.optionalString withX ''
    wrapProgramShell $out/bin/gnuplot \
       --prefix PATH : '${
         lib.makeBinPath [
           gnused
           coreutils
           fontconfig.bin
         ]
       }' \
       "''${gappsWrapperArgs[@]}" \
       "''${qtWrapperArgs[@]}" \
       --run '. ${./set-gdfontpath-from-fontconfig.sh}'
  '';
```

(And drop `installTargets = [ "install" "install-info" ];`.)
