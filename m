From: "hpoussin" <hpoussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Evolution crashes when opening a PDF attachment on nixos-unstable
Date: Wed, 29 Oct 2025 21:18:05 +0000
Message-ID: <447162.c3464093787@nixpkgs.nixlore.dev>
In-Reply-To: <447162@nixpkgs.nixlore.dev>
References: <447162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447162#issuecomment-3464093787
X-GitHub-Login: hpoussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been broken by commit [bf4844306f4e3b2a127bef2d6c4442506a4942cb](https://github.com/NixOS/nixpkgs/commit/bf4844306f4e3b2a127bef2d6c4442506a4942cb) on branch 25.05.
This has already been reported upstream on [issue 3124](https://gitlab.gnome.org/GNOME/evolution/-/issues/3124).
It seems that Evolution was using WebKitGTK incorrectly, but it was working with older WebKitGTK versions.

The solution is to either downgrade WebKitGTK to version < 2.49.4, or upgrade Evolution to version 2.58.0 or to apply [this Evolution patch](https://gitlab.gnome.org/GNOME/evolution/-/commit/811a6df1f990855e49ecc0ba7b1a7f7a5ec251e6).

In the meantime, you can use the following overlay:
```
final: prev:
{
  evolution = prev.evolution.overrideAttrs(old: {
    patches = (old.patches or []) ++ [
      (final.fetchurl {
        url = "https://gitlab.gnome.org/GNOME/evolution/-/commit/811a6df1f990855e49ecc0ba7b1a7f7a5ec251e6.diff";
        sha256 = "1kjj321h9k55gyx89sm98lgd30nd6fki8vmf40al8rrpndfkpwmc";
      })
    ];
  });
} 
```
