From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Mon, 09 Mar 2026 02:09:58 +0000
Message-ID: <496466.c4020642909@nixpkgs.nixlore.dev>
In-Reply-To: <496466@nixpkgs.nixlore.dev>
References: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-4020642909
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have overrides on several packages that normally depend on nix to make them depend on lix

For me using nixpkgs overlay to replace all nix with the fork from DeterminateSystems fixes for me.
Assume the flake input with url https://flakehub.com/f/DeterminateSystems/nix-src/%2A is named as `detsys-nix`, using
```nix
{
  nixpkgs.overlays = [
    (final: prev: { nix = inputs.detsys-nix.packages."${pkgs.stdenv.system}".default; })
  ];
}
```
instead of
```nix
{
  nix.package = inputs.detsys-nix.packages."${pkgs.stdenv.system}".default;
}
```
