From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Tue, 13 Oct 2026 10:15:53 +0000
Message-ID: <525313.c6143332185@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313#issuecomment-6143332185
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason to keep this PR open?

Yea, its still needed. I checked the latest cached darwin build and the bundled 7 zip library is still intel only:
```sh
$ curl -fsSL -H 'Accept: application/json' https://hydra.nixos.org/job/nixpkgs/trunk/ghidra.aarch64-darwin/latest-finished | jq .
$ nix copy --from https://cache.nixos.org /nix/store/vbm7gz7fch5718j39i3nifcja06nv181-ghidra-12.1.2
$ file /nix/store/vbm7gz7fch5718j39i3nifcja06nv181-ghidra-12.1.2/lib/ghidra/Ghidra/Features/FileFormats/data/sevenzipnativelibs/Mac-x86_64/lib7-Zip-JBinding.dylib

/nix/store/vbm7gz7fch5718j39i3nifcja06nv181-ghidra-12.1.2/lib/ghidra/Ghidra/Features/FileFormats/data/sevenzipnativelibs/Mac-x86_64/lib7-Zip-JBinding.dylib: Mach-O 64-bit x86_64 dynamically linked shared library, flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|NO_REEXPORTED_DYLIBS>
```
12.1.4 also [still uses the same prebuilt dependency](https://github.com/NixOS/nixpkgs/blob/051e2b1684cdfcef4a1d814087be83ce90e7b766/pkgs/tools/security/ghidra/deps.json#L528-L531) too

The other fixes are needed to get Ghidra and its extensions building in the darwin sandbox too, but I can move them to another PR if that's what's holding this one
