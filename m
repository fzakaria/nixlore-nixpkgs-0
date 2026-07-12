From: "guilherme-n-l" <guilherme-n-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lima: 2.1.4 (aarch64-darwin) Fails to Build on Tahoe 26.2
Date: Sun, 12 Jul 2026 01:45:52 +0000
Message-ID: <540426.c4949516538@nixpkgs.nixlore.dev>
In-Reply-To: <540426@nixpkgs.nixlore.dev>
References: <540426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540426#issuecomment-4949516538
X-GitHub-Login: guilherme-n-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/536365 may be the general fix and needs validation.

```sh
nix build -L --no-link --impure --expr '
  let
    pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/a62e6edd6d5e1fa0329b8653c801147986f8d446") {
      system = builtins.currentSystem;
      overlays = [
        (final: prev: {
          lima = prev.lima.overrideAttrs (old: {
            nativeBuildInputs =
              (old.nativeBuildInputs or [ ]) ++ [ final.llvmPackages.lld ];
            NIX_CFLAGS_LINK = "-fuse-ld=lld";
          });
        })
      ];
    };
  in
    pkgs.lima
  '
```
avoids the the ld issue just fine (Tahoe 26.5 (25F71)). But then yields a bin without `LC_UUID` flag, failing to properly build.

Maybe using something similar to https://github.com/NixOS/nixpkgs/pull/540463 would resolve the issue for now.

But further investigation is needed for a proper solution.
