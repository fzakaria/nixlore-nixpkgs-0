From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 22:33:18 +0000
Message-ID: <461884.c3536993450@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536993450
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this on aarch64-darwin without cross.

```
$ python -c "import sys; print(sys.executable, sys.prefix)"
/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13 /nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9
$ strings $(which python3)
...
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13' \
    --inherit-argv0 \
    --set 'PYTHONNOUSERSITE' 'true'
...
$ nix flake metadata
...
Inputs:
└───nixpkgs: github:nixos/nixpkgs/c5ae371f1a6a7fd27823bc500d9390b38c05fa55
    Last modified: 2025-11-12 12:02:36
```

`flake.nix`:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = function: builtins.mapAttrs (system: pkgs: function pkgs) nixpkgs.legacyPackages;
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            (pkgs.python3.withPackages (pyPkgs: [
              pyPkgs.pandas
            ]))
          ];
        };
      });
    };
}
```
