From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Thu, 26 Mar 2026 12:02:51 +0000
Message-ID: <496822.c4134078589@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4134078589
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, using [this flake](https://github.com/ISibboI/numpy-nixpkgs-sigill), I can use numpy on my old machine:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem
      (system:
        let
          overlays = [ (final: prev: {
            python314Packages.numpy = prev.python314Packages.numpy.overrideAttrs (old: { mesonFlags = (old.mesonFlags or []) ++ [
              "-Dcpu-baseline=native"
              "-Dcpu-dispatch=none"
            ];}); 
          }) ];
          pkgs = import nixpkgs {
            inherit system overlays;
          };
        in
        with pkgs;
        {
          devShells.default = mkShell {
            buildInputs = [ python314 python314Packages.numpy ];
          };
        }
      );
}
```

However, using the same overlay in my configuration.nix does not help, home assistant still crashes with SIGILL on startup.
