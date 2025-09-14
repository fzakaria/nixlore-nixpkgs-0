From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dwm
Date: Sun, 14 Sep 2025 10:24:31 +0000
Message-ID: <442855.c3289425588@nixpkgs.nixlore.dev>
In-Reply-To: <442855@nixpkgs.nixlore.dev>
References: <442855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442855#issuecomment-3289425588
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sevenpkgs You want to add the `libxcb` to your build inputs:
```sh
$ nix-build -E 'let
  pkgs = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/c23193b943c6c689d70ee98ce3128239ed9e32d1.tar.gz";
    sha256 = "sha256:0vgk8mrprrh6w7zw2id3hc858kqw5pwdc52ma2f95rz36gchxcc4";
  }) {};
in (
  pkgs.dwm.overrideAttrs (
    prev: {
      patches = (prev.patches or []) ++ [
        (pkgs.fetchpatch2 {
          url = "https://dwm.suckless.org/patches/swallow/dwm-swallow-6.3.diff";
          hash = "sha256-e1ozu4fNhqMQCkgqzskgHIsnx/t22Ee9tI1rL2e1EyA=";
        })
      ];

      # what your are probably missing
      buildInputs = (prev.buildInputs or []) ++ [ pkgs.xorg.libxcb ];
    })
  )'
/nix/store/rv49jn47nkxlw6mrxyswjy57j183w4p2-dwm-6.6
```
