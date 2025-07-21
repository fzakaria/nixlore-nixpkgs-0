From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Mon, 21 Jul 2025 13:58:11 +0000
Message-ID: <427145.c3096897307@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3096897307
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _think_ that in the meantime `staging` has changed so that hydra also builds its `stdenv` regularly. Does that mean basing off and into `staging` could be an option?

This would be pretty expensive still, since we'd need to build up to GHC and also all dependencies of Haskell packages like GTK, webkit, LLVM, etc. It would also be very annoying given how broken staging can be at times: We'd often wouldn't be able to tell if just the dependency of a package fails or if it's broken as well.

> Alternatively, would using `staging-next` help in any way?

This has the same problems with broken dependencies as staging, but to a lesser extent. Cache availability would probably not be much worse than it is now. We'd, however, need to coordinate our work more with staging-next cycles since we could only merge at the beginning of a cycle without invalidating pretty much all of staging-next's cache again.

I guess this would mean that we'd need to make a sort of `haskell-updates-staging` branch that would later merge (at the appropriate time) into `staging-next` to avoid having to wait for the next staging-next with a finished  haskell-updates branch if our cycles don't quite line up.

> I think there were ideas to move shellcheck into passthru tests

I'm still very much in favor of that. I don't think we should use `writeShellApplication` in nixpkgs since the dependency on GHC is quite ridiculous and we have the ability to run shellcheck in CI (on checked in scripts or via passthru.tests). I think the bigger and probably unsolvable problem is pandoc as of late.
