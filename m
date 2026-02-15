From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.60.0 -> 0.60.3
Date: Sun, 15 Feb 2026 13:03:26 +0000
Message-ID: <488091.c3904415109@nixpkgs.nixlore.dev>
In-Reply-To: <488091@nixpkgs.nixlore.dev>
References: <488091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488091#issuecomment-3904415109
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install Navidrome version 0.60.3 from this pull request using an overlay, but got the following error:
```
github.com/navidrome/navidrome/adapters/taglib: invalid flag in pkg-config --cflags: --define-prefix
error: Cannot build '/nix/store/kslqk9dbr1r4x9jz0fnxsar1k4z38gj9-navidrome-0.60.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wwxpnhik2fscc787bf02j8nmarqcvk8x-navidrome-0.60.3
error: Cannot build '/nix/store/hgnh8sgwc219f90g8gp01f15fr43qik6-unit-navidrome.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/97cil03bbhm41k6q09xsiakpazkyhabr-unit-navidrome.service
error: Cannot build '/nix/store/mz4hvbvyngl1wx8cdasv1g0prizhg9lz-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fjb7r2c9c4inl08ywd75ii8hwgwrdhc8-system-units
error: Cannot build '/nix/store/6cvqw5jrwy2izhgdgij5jdm68bnbz39j-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rlfb6iqfixgjdal7dq8kwhjwc3wgkhhz-etc
error: Cannot build '/nix/store/a6s6xk2ba78nqcwcmgrfl7sbbcw5df7p-nixos-system-example-25.11.5960.3aadb7ca9eac.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8sivr8gaf9a4nmnfa77s00msihzkk80y-nixos-system-example-25.11.5960.3aadb7ca9eac
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
This is the same error as I get with version 0.59.0, the version from nixpgs stable. The error is detailed in https://github.com/NixOS/nixpkgs/issues/481611 and seems related to the version of golang.

In other words, it doesn't create a new error, but neither does it fix the existing one.
