From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `lib.trivial.version` with `lib.trivial.release`
Date: Tue, 17 Feb 2026 08:34:57 +0000
Message-ID: <490978.c3913073056@nixpkgs.nixlore.dev>
In-Reply-To: <490978@nixpkgs.nixlore.dev>
References: <490978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490978#issuecomment-3913073056
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using this will still mean that the version bump every 6 months will potentially have to go to `staging`, right?

Yes, it would. 

> I think that might break the RM workflow; cc @NixOS/nixos-release-managers?

Indeed, it would break our workflow and would mean that we need to do our [direct changes](https://nixos.github.io/release-wiki/Branch-Off.html#direct-changes) on the staging branch instead of on the master branch. Which would lead to the version of the unstable channel needing to wait one staging cycle until the version number gets propagated to the users, e.g., no state version changes and breaking changes until the next staging cycle is merged.

Note that this PR would still have to be merged so that users don't need to rebuild everything once staging-next gets merged into master, and we don't need to rebuild staging-next if we change it to something else.

Maybe we could also just hardcode the version here and manually update the version on staging when doing a release; we would need to add that to the wiki.
