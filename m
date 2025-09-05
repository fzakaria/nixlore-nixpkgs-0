From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build: gnutls-3.8.10 testsuite fails on zen5
Date: Fri, 05 Sep 2025 00:32:35 +0000
Message-ID: <440279.c3256607299@nixpkgs.nixlore.dev>
In-Reply-To: <440279@nixpkgs.nixlore.dev>
References: <440279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440279#issuecomment-3256607299
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround analog to https://github.com/NixOS/nixpkgs/issues/440270#issuecomment-3256594358: Build only this package without the architecture arguments.

overlays/plain-pkgs.nix:
```nix
self: super:
let
  # import the channel's nixpkgs as a separate instance without architecture-specific arguments
  pkgsPlain = import <nixpkgs> { system = "x86_64-linux"; };
in
{
  gnutls = pkgsPlain.gnutls; # https://github.com/NixOS/nixpkgs/issues/440279
}
```
config.nix:
```nix

  nixpkgs = {
    overlays = [
      (import ./overlays/plain-pkgs.nix)
    ];
  };
```
