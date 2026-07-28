From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Tue, 28 Jul 2026 07:22:00 +0000
Message-ID: <543446.c5101170935@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5101170935
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fish isn't a POSIX-compatible either is it? what does its module do remedy that and justify adding it to environment.shells?

Nothing, apparently. I'd wager that nobody considered this, because fish is older and the userbase is hence more mature and less likely to miss the implications of a non-POSIX shell.

As circumstantial evidence, the arch wiki explicitly goes over the "POSIX condom" setup, and most fish users I know do that in practice. The arch wiki doesn't even talk about using nushell as a login shell, on the other hand.

I'd suggest adding a warning to fish as well, tbh. I'd also enjoy a `posixCondom.enable` option, because it describes what's going on *so* well. Happy to add that to this module in a follow-up PR.

> As for correctness, any solution that makes NixOS (and nixpkgs by extension) less reliant on bash is a more correct one than a solution that marries us to bash even further.

And instead marry us to nushell? I don't think adding nushell autoloads to everything is the solution here.

I agree that anything that moves us closer to an interpreter-less OS is the right move, and that *would* imply completely deprecating `etc.shells` rarher than adding nushell to it. I'd guesstimate that's a good 15-20 years away though, until then I think we should integrate with legacy cruft in low-maintenance ways.
