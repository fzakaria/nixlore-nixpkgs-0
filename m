From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix build
Date: Sat, 03 Oct 2026 16:09:34 +0000
Message-ID: <568978.c5970917647@nixpkgs.nixlore.dev>
In-Reply-To: <568978@nixpkgs.nixlore.dev>
References: <568978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568978#issuecomment-5970917647
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest the patch route. This is the only package that would pull in a `gcc15Stdenv` for me atm.
As an additional note this ends up on systems that do [environment.enableAllTerminfo](https://search.nixos.org/options?channel=unstable&query=terminfo&type=options#show=option%253Aenvironment.enableAllTerminfo) rather than explicitly install `rxvt-*`.

Temporary overlay
```nix
nixpkgs.overlays = [
  (final: prev: {
    rxvt-unicode-unwrapped =
      assert prev.rxvt-unicode-unwrapped.version == "9.31";
      prev.rxvt-unicode-unwrapped.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
          (prev.fetchpatch {
            name = "rxvt-unicode-9.31-cxx20.patch";
            url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-terms/rxvt-unicode/files/rxvt-unicode-9.31-cxx20.patch?id=785ecf0b5343348e298a5fad9c46ba58b9b303fe";
            sha256 = "sha256-+0Tw40h1ae850ASCRnsfuareLpV49zzwmo1KJyLandk=";
          })
        ];
      });
      # or 
      # prev.rxvt-unicode-unwrapped.override { stdenv = prev.gcc15Stdenv; };
  })
];
```
