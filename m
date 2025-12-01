From: "l-raider" <l-raider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deadbeef
Date: Mon, 01 Dec 2025 11:32:10 +0000
Message-ID: <466710.c3596033167@nixpkgs.nixlore.dev>
In-Reply-To: <466710@nixpkgs.nixlore.dev>
References: <466710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466710#issuecomment-3596033167
X-GitHub-Login: l-raider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking.

I tried to exclude the dependency, but unsurprisingly it did not work as deadbeef probably needs it:
```
   nixpkgs.overlays = [
     (self: super: {
       deadbeef = super.deadbeef.overrideAttrs (old: {
         buildInputs = builtins.filter (pkg: pkg != super.swift-corelibs-libdispatch) (
           old.buildInputs or [ ]
         );

       });

       deadbeef-with-plugins = super.deadbeef-with-plugins.override {
         deadbeef = self.deadbeef;
       };
     })
   ];

Error:
lastfm.c:26:10: fatal error: 'dispatch/dispatch.h' file not found
   26 | #include <dispatch/dispatch.h>
      |          ^~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:570: lastfm_la-lastfm.lo] Error 1
make[2]: Leaving directory '/build/source/plugins/lastfm'
make[1]: *** [Makefile:688: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:553: all] Error 2
error: Cannot build '/nix/store/f8vjs7g2xw323dr1991cxgv2sh9g4dnh-deadbeef-1.10.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ljqg6fwmfg1lkd6w50fc64rq5fz9v2pf-deadbeef-1.10.0
error: Cannot build '/nix/store/n7hd4c6zicvc99zcgfhl2slphlnqhl8a-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zkpll3gbb5ivncykrx89qyg57kisb1z7-system-path
error: Cannot build '/nix/store/hzaxx3c58lzakr8c3yhm36ycyp06g620-nixos-system-gpc-25.11.650.8bb5646e0bed.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xfsfs7avc8pxgblhzw25v7h6inh87qnm-nixos-system-gpc-25.11.650.8bb5646e0bed
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
Any chance you know if it possible to force an older version of swift to workaround this issue @pancaek ?
