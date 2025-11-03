From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.20 -> 2025.21
Date: Mon, 03 Nov 2025 00:06:15 +0000
Message-ID: <457492.r3409126769@nixpkgs.nixlore.dev>
In-Reply-To: <457492@nixpkgs.nixlore.dev>
References: <457492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457492#pullrequestreview-3409126769
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This successfully builds for me on `x86_64-linux`.

Unfortunately, the example from https://github.com/NixOS/nixpkgs/pull/450298#pullrequestreview-3319288757 that I've been using to test this package no longer works; it was broken by #456275.

That is, this `flake.nix` works...
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/93a08ba7f2f204ddfc0179849f053451815f6a50";
  };
  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      helloSlang = pkgs.writeText "hello.slang" ''
        export __extern_cpp int main()
        {
            printf("Hello, world!\n");
            return 0;
        }
      '';
    in
    {
      packages.${system}.default =
        pkgs.runCommand "hello"
          {
            buildInputs = [
              pkgs.shader-slang
              pkgs.stdenv.cc
            ];
          }
          ''
            mkdir -p $out/bin
            slangc ${helloSlang} -target executable -o $out/bin/hello
          '';
    };
}
```
... and this `flake.nix` fails.
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/57c941d161b2a9a53a206e04d0640baa35aa79de";
  };
  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      helloSlang = pkgs.writeText "hello.slang" ''
        export __extern_cpp int main()
        {
            printf("Hello, world!\n");
            return 0;
        }
      '';
    in
    {
      packages.${system}.default =
        pkgs.runCommand "hello"
          {
            buildInputs = [
              pkgs.shader-slang
              pkgs.stdenv.cc
            ];
          }
          ''
            mkdir -p $out/bin
            slangc ${helloSlang} -target executable -o $out/bin/hello
          '';
    };
}
```
```
gcc 14.3: /tmp/unknown-tofGRH.cpp(26): warning :  #pragma once in main file
   26 | #pragma once
      |         ^~~~
gcc 14.3: /tmp/unknown-tofGRH.cpp(2303): warning :  #pragma once in main file
 2303 | #pragma once
      |         ^~~~
gcc 14.3: /tmp/unknown-tofGRH.cpp(7723): error :  stl.h: No such file or directory
 7723 | #        include "stl.h"
      |                  ^~~~~~~
compilation terminated.
```
Same error on this PR as well, but I'm approving anyways because it was already broken before.

Reviewed-by: samestep <samestep@users.noreply.github.com>
