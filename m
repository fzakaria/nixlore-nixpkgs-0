From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Tue, 26 Aug 2025 15:38:16 +0000
Message-ID: <427145.c3224713034@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3224713034
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn and I discussed this a bit. From our perspective, the best thing for the haskell team would be a `haskell-updates-next` branch. Setup would be similar to staging -> staging-next -> master, where we'd do haskell-updates -> haskell-updates-next -> master.

There'd be a significant difference between haskell-updates-next and staging-next, though: The goal for haskell-updates-next would not be to stabilize and bugfix regressions, but only to *build all reverse dependencies before hitting master*. This means we'd essentially be going back to the "old" flow of merging directly into master, but with an additional build step in between, so that we're not getting too many rebuilds on master. The haskell-updates-next branch would build `release.nix`, so all packages, not just haskell.

We're hoping that this would be possible to do resource-wise. Here's why:
- haskell-updates would continue to only build linux and only `release-haskell.nix`. That's the same 7k packges we are currently building.
- Unlike staging-next, haskell-updates-next would need to rebuild "only" 23k linux and 16k darwin packages, so much smaller. 7k of these should already be built from haskell-updates.
- Unlike staging-next, haskell-updates-next would only target master, but not the stable branches.
- Unlike staging-next, haskell-updates-next would not be iterated on, so "build once and ship it"

This means, we'd be looking at a haskell-updates-next jobset every roughly every two weeks *or less*. The jobset should probably finish within a day or two? (No experience here, that would be my guess, not sure *how* slow darwin is)

Does this sound feasible at all?
