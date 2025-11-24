From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: stackage LTS 24.16 -> LTS 24.19
Date: Mon, 24 Nov 2025 12:14:57 +0000
Message-ID: <460624.c3570504037@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624#issuecomment-3570504037
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the calendar my spot in the rotation starts today and I am taking over from @maralorn. I didn't see any handover two weeks ago and couldn't find any other documentation on where things stand, so I looked into it:

- This PR will not make it into 25.11 anymore, because staging has already branched off. That's unless we backport this to staging-25.11 after merge.
- We have full visibility right now, but I don't think notifications for build failures have been sent already. I'm not sure whether that's needed at all, because:
  - `echidna` was already broken last cycle, I believe, we'll just need to mark it as broken on the top-level.
  - HLS and hlint need to be fixed
  - I think I already saw PRs for `taffybar` and some static stuff somewhere in my list of notifications
  
  -> We should be on our way to fix these things already.
- From the compiler side, the following will likely be on the list for this cycle:
  - According to https://discourse.haskell.org/t/ghc-9-12-3-rc2-is-now-available/13252, GHC 9.12.3 might be released this week.
  - GHC 9.14.1-rc2 was released 18d ago (https://discourse.haskell.org/t/ghc-9-14-1-rc2-is-now-available/13231), so maybe it will be ready as well soon-ish. We already have https://github.com/NixOS/nixpkgs/pull/463978 working on this.
- Since we're at the beginning of the 26.05 cycle with this now, I'd like to get https://github.com/NixOS/nixpkgs/pull/445672 merged and then iterate on it later. We might even bump the default GHC version for `pkgsStatic` now, although I haven't fully grasped the concerns in https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3567800782, yet.
