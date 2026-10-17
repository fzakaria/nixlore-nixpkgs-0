From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Sat, 17 Oct 2026 16:12:01 +0000
Message-ID: <496466.c6236402014@nixpkgs.nixlore.dev>
In-Reply-To: <496466@nixpkgs.nixlore.dev>
References: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-6236402014
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-4020642909
> ```nix
> {
>   nixpkgs.overlays = [
>     (final: prev: { nix = inputs.detsys-nix.packages."${pkgs.stdenv.system}".default; })
>   ];
> }
> ```
Note this won't pass the current nixpkgs config in NixOS module option `nixpkgs.*` to that flake input as accessing `packages.*` use its own [`import nixpkgs { <config> }`](https://github.com/DeterminateSystems/nix-src/blob/b9ca37a0d89afc5a8cf4ee56c6702374aa9c9c87/flake.nix#L100), this can be check with expr `[pkgs.stdenv pkgs.nix.stdenv pkgs.nix]`.
So if you've set [`nixpkgs.{hostPlatform,localSystem}.gcc.{arch,tune}`](https://wiki.nixos.org/wiki/Build_flags#Building_a_package_for_a_specific_CPU) for global `-march` and `-mtune` cc flag, it won't affect this nix overlay.

Using their existing overlay would pass nixpkgs config:
```nix
nixpkgs.overlays = [ inputs.detsys-nix.overlays.default ];
```
or
```nix
nixpkgs.overlays = [
  (final: _: { nix = (inputs.detsys-nix.lib.makeComponents { pkgs = final; }).nix-everything; })
];
```
if you want to explicit overlay the `pkgs.nix` only as in https://github.com/DeterminateSystems/nix-src/commit/9b9e49e8e475e8fdef7866306e43451a0be26438

Related:
https://discourse.nixos.org/t/inheriting-nixpkgs-configuration-in-flakes/57647
https://discourse.nixos.org/t/how-to-allowunfree-in-dependant-flake/41015
