From: "nstgc" <nstgc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extest: Is built as a 32b binary, but Steam is now 64b
Date: Sun, 22 Nov 2026 18:09:12 +0000
Message-ID: <587088.c7083383940@nixpkgs.nixlore.dev>
In-Reply-To: <587088@nixpkgs.nixlore.dev>
References: <587088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587088#issuecomment-7083383940
X-GitHub-Login: nstgc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Krutonium Thanks! That worked.

For those looking for a somewhat less minimal version, this is what I used:
```nix
let
  unstablePkgs = import <unstable> {};
in
{
  nixpkgs.overlays = [
    (final: prev: {
      extest = unstablePkgs.extest;
    })
  ];
  programs.steam.extest.enable = true;
}
```
Or I think that should work. It's an elided version of the .nix file I use for gaming which I then `include` into configurations.nix.
