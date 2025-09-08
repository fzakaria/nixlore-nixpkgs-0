From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc{924,963,984}Binary: use `broken` for NCG check
Date: Mon, 08 Sep 2025 01:35:30 +0000
Message-ID: <441069.c3264293390@nixpkgs.nixlore.dev>
In-Reply-To: <441069@nixpkgs.nixlore.dev>
References: <441069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441069#issuecomment-3264293390
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like my work in https://github.com/NixOS/nixpkgs/pull/440774 should help a lot with that; funny that someone else was already backporting LLVM support patches to GHC.

Interesting to hear that the Debian binary package works. Maybe @sternenseemann talking about [other distros’ binaries not working](https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3261775317) is out of date. Not sure whether that’s more or less nice than the [cross‐built GHC 9.4.8 bootstrap](https://github.com/NixOS/nixpkgs/pull/440976#issuecomment-3263943548) plan, but it’s at least fewer moving parts. I do wonder how Debian produced those binaries in the first place.

I don’t think the `broken` condition will need adjusting once https://github.com/NixOS/nixpkgs/pull/440774 lands, since `ghc966LoongArch64Binary` will be a separate package. Actually, it should simplify things, since most of the GHC patches will already be incorporated by my PR.

It would be cool to see some of this stuff upstreamed, especially if we wire up the “chain everything back to GHC 9.4.8” plan.
