From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Mon, 08 Sep 2025 15:55:49 +0000
Message-ID: <439258.c3266957646@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3266957646
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gave `pkgsStatic.haskell.compiler.ghc94` a try last night:

Does it work without `pkgsStatic`, i.e. just a cross GHC 9.4.8? (`pkgsCross` and `pkgsStatic` don’t nest well, IIRC, but not sure if that’s how you were doing it.)

If it does, and the resulting GHC can compile working programs on a PowerPC machine, then the packaging into a binary package part would still need figuring out, but we’d have at least proved the basic concept of cross‐compiling a GHC for bootstrap.

BTW, apparently it is actually viable to [use Debian’s binary packages](https://github.com/NixOS/nixpkgs/pull/441069#pullrequestreview-3194666442) for bootstrap. Maybe you can steal some ideas from https://github.com/loongson-community/nixpkgs/commit/0d111ea822430116bfcc194c7dd2ac1cfec76c98 for a simpler way of achieving this. https://github.com/NixOS/nixpkgs/pull/440976 working on chaining everything back to 9.4.8 might help too. The “cross‐build bootstrap GHCs ourselves” thing seems like a cleaner approach since I imagine cross‐compiling from an old version is precisely what Debian does anyway (though I’m not certain and would really like to know for sure), but if it doesn’t yet work then Debian packages may be the most expedient solution.

> Checked on `nixpkgs-unstable` a day or two ago, didn't seem cached - wanted to build `powerpc64-unknown-linux-gnuabielfv1-gcc` etc on my local machine. The toolchain for the ELFv2 target wasn't cached either. But I'm on an aarch64-linux machine, so that might not help... Cross-compiling from ARM to something else seems like abit of an unusual thing to do :)
> 
> > in which case I think it would be reasonable to ensure that gets built on Hydra like we do many other cross toolchains
> 
> Do you happen to know what would need to be done to enable that? Or if those toolchains are only getting prebuilt for x86_64, and not ARM... I guess that's fine then.

Take a look at `pkgs/top-level/release-cross.nix`. The toolchains are built for AArch64 too, I’m pretty sure. There is a lot of pretty useless ancient nonsense in there; I’m sure adding something that is actively being worked on would be more than welcome.
