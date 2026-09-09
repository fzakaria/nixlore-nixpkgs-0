From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 00:21:05 +0000
Message-ID: <557896.rc3963464979@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3963464979
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
> @@ -0,0 +1,253 @@
> [...]
> +    cp -r ${lib.escapeShellArg docLinks}/* "$doc"
> +    cp -r ${lib.escapeShellArg manLinks}/* "$man"
> +
> +    # Make writable temporarily to allow for the fixups below to be made to the outputs.
> +    chmod -R u+w "$out/bin" "$out/lib" "$out/nix-support"
> +
> +    # Swift expects to find Clang next to it.
> +    ln -s ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.clang "clang")} "$out/bin/clang"

Apparently there's also C++ interop mode, and it needs clang++ too.

```nix
let
  pkgs = import /home/ihrachyshka/src/nixpkgs { };
  cxxHeader = builtins.toFile "CxxLib.h" ''
    struct Point {
      int x;
      int doubled() const { return x * 2; }
    };
  '';
  moduleMap = builtins.toFile "module.modulemap" ''
    module CxxLib {
      header "CxxLib.h"
      requires cplusplus
      export *
    }
  '';
  swiftSource = builtins.toFile "main.swift" ''
    import CxxLib

    let point = Point(x: 21)
    print(point.doubled())
  '';
in
pkgs.stdenv.mkDerivation {
  pname = "swift-cxx-interop-clangxx-repro";
  version = "1";

  dontUnpack = true;

  nativeBuildInputs = [ pkgs.swiftPackages.swift ];

  installPhase = ''
    mkdir -p include "$out/bin"
    cp ${cxxHeader} include/CxxLib.h
    cp ${moduleMap} include/module.modulemap

    swiftc \
      -module-cache-path "$TMPDIR/module-cache" \
      -cxx-interoperability-mode=default \
      -I include \
      ${swiftSource} \
      -o "$out/bin/repro"

    test "$("$out/bin/repro")" = 42
  '';
}
```

```
>  nix-build /tmp/swift-cxx-interop-clangxx-repro.nix --no-out-link
building '/nix/store/kxn73ffp3q2r32s4gwkg5aildz7gbkzw-swift-cxx-interop-clangxx-repro-1.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
error: unableToFind(tool: "clang++")
error: build of '/nix/store/kxn73ffp3q2r32s4gwkg5aildz7gbkzw-swift-cxx-interop-clangxx-repro-1.drv' on 'ssh-ng://ihrachyshka@builder1' failed: Cannot build '/nix/store/kxn73ffp3q2r32s4gwkg5aildz7gbkzw-swift-cxx-interop-clangxx-repro-1.drv'.
       Reason: builder failed with exit code 1.
```
