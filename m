From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl{,_0_2{0,3,7}}, libffi{,Real,_3_3}, darwin.libffi: using `nixpkgs.hostPlatform.gcc.arch` as the value of config `--with-gcc-arch`
Date: Mon, 08 Jun 2026 17:58:08 +0000
Message-ID: <528642.c4651872382@nixpkgs.nixlore.dev>
In-Reply-To: <528642@nixpkgs.nixlore.dev>
References: <528642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528642#issuecomment-4651872382
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given file `test.nix` with content:
```nix
let
  pkg = "libffi";
  nixpkgs = import ./default.nix {
    localSystem = {
      gcc = rec {
        arch = "skylake";
        tune = arch;
      };
      system = "x86_64-linux";
    };
    overlays = [
      (final: prev: {
        ${pkg} = prev.${pkg}.overrideAttrs (prev: {
          preBuild = (prev.preBuild or "") + ''
            echo $NIX_CFLAGS_COMPILE
            exit 1
          '';
          nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [ final.breakpointHook ];
        });
      })
    ];
  };
in
nixpkgs.pkgs.${pkg}
```
then run `nix-build test.nix` gives me:
```
[...]
Running phase: buildPhase
-frandom-seed=2r79hp9q4l
build for libffi-3.5.2 failed in buildPhase with exit code 1
To attach, run the following command:
[...]
```

Even with this dummy drv:
```nix
nixpkgs.pkgs.stdenv.mkDerivation {
  name = "test CFLAGS";
  dontUnpack = true;
  buildPhase = ''
    echo $NIX_CFLAGS_COMPILE | tee $out
  '';
}
```
`$NIX_CFLAGS_COMPILE` still contains only `-frandom-seed` that added by https://github.com/NixOS/nixpkgs/blob/6febcbebf23a70d09afa1bd413c69132ebc167df/pkgs/build-support/setup-hooks/reproducible-builds.sh#L5, no `-m{arch,tune}`.
