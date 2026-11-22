From: "cornservant" <cornservant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usearch: missing headers
Date: Sun, 22 Nov 2026 13:19:04 +0000
Message-ID: <591729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591729
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The [usearch headers](https://github.com/unum-cloud/USearch/blob/main/include/usearch) are not contained in `out`, `lib`, nor `dev`.

### Steps to reproduce

inspect the nix store items for `usearch` on a recent nixpkgs revision (e.g. `09f5fab8affec328c555d933aa0a66d8d4cb1ba4`) 

they do contain numkong header files, but no usearch header files.

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/09f5fab8affec328c555d933aa0a66d8d4cb1ba4";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        shellHook = ''
          find ${pkgs.usearch.dev}
          find ${pkgs.usearch.lib}
          find ${pkgs.usearch.out}
        '';
      };
    };
}
```

### Expected behaviour

usearch.dev contains usearch header files, for example [dense/types.hpp](https://github.com/unum-cloud/USearch/blob/main/include/usearch/dense/types.hpp)

### Screenshots

_No response_

### Relevant log output

```console
Terminal output when entering the devShell of the minimal reproducer above:


/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/module.modulemap
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/attention
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/attention/sapphireamx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/attention/sme.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/attention.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/capabilities.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/diamond.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/sapphire.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/cast.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved/smef64.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/curved.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/alder.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/diamond.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/neonfhm.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/neonfp8.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/neonsdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/rvvbb.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/rvvbf16.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/rvvhalf.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/sapphire.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/sierra.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/sve.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/svebfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/svehalf.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/svesdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dot.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/alder.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/diamond.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/graniteamx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/neonfhm.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/neonfp8.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/neonsdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/sapphireamx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/sierra.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/sme.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/smebi32.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/smef64.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/smehalf.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/dots.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/neonfhm.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/neonhalf.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/sapphire.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/each.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/geospatial.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/matrix.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/alder.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/neonsdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/sapphireamx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/sme.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/maxsim.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/neonfhm.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/mesh.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/numkong.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/numkong.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/probability.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/random.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/random.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/alder.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/neonfhm.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/neonsdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/sierra.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/sve.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/reduce.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/neonhalf.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/sapphire.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/scalar.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/rvvbb.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/sve.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/set.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/smebi32.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sets.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse/sve2.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse/turin.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/sparse.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/alder.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/diamond.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/neonfp8.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/neonsdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/rvvbf16.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/rvvhalf.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/sierra.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/sve.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/svebfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/svehalf.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/svesdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatial.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/alder.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/diamond.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/genoa.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/graniteamx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/icelake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/loongsonasx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/neonbfdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/neonfhm.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/neonfp8.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/neonsdot.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/powervsx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/sapphireamx.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/sierra.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/sme.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/smef64.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/spatials.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/tensor.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry/README.md
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry/haswell.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry/neon.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry/rvv.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry/serial.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry/skylake.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry/v128relaxed.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/trigonometry.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/types.h
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/types.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/include/numkong/vector.hpp
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/nix-support
/nix/store/ad9qdvpdywzl07nnfwfz4m900vvk42jj-usearch-2.26.0-dev/nix-support/propagated-build-inputs
/nix/store/jcc93i3ppa5pxpm5b1dz24yjrc5sklcg-usearch-2.26.0-lib
/nix/store/jcc93i3ppa5pxpm5b1dz24yjrc5sklcg-usearch-2.26.0-lib/lib
/nix/store/jcc93i3ppa5pxpm5b1dz24yjrc5sklcg-usearch-2.26.0-lib/lib/libnumkong.so
/nix/store/jcc93i3ppa5pxpm5b1dz24yjrc5sklcg-usearch-2.26.0-lib/lib/libsqlite3.so
/nix/store/jcc93i3ppa5pxpm5b1dz24yjrc5sklcg-usearch-2.26.0-lib/lib/libusearch_c.so
/nix/store/jcc93i3ppa5pxpm5b1dz24yjrc5sklcg-usearch-2.26.0-lib/lib/libusearch_sqlite.so
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch.h
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_bf16.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_bf16c.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_e2m3.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_e3m2.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_e4m3.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_e5m2.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_f16.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_f16c.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_f32.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_f32c.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_f64.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_f64c.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_i16.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_i32.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_i4.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_i64.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_i8.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_other.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_u1.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_u16.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_u32.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_u4.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_u64.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/dispatch_u8.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/numkong.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/parallel.c
/nix/store/xq7lxankhgxakznwm9v7m1z8a82znxp9-usearch-2.26.0/share/doc/numkong/src/parallel.h
```

### Additional context

Wasn't able to replace the vendored `usearch` in Tracy 0.14.x or 0.15.x due to missing headers: https://github.com/NixOS/nixpkgs/pull/590887

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.3, NixOS, 26.05 (Yarara), 26.05.20261116.f684076`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/68xgm5zbxacsrzlc64pz3w0pl44rbzw8-source`

### Notify maintainers

@SuperSandro2000 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591729
