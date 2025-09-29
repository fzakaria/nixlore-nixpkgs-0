From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etlegacy-unwrapped: cleanup, remove obsolete things, restore `fakeGit`
Date: Mon, 29 Sep 2025 19:18:36 +0000
Message-ID: <445740.c3348689014@nixpkgs.nixlore.dev>
In-Reply-To: <445740@nixpkgs.nixlore.dev>
References: <445740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445740#issuecomment-3348689014
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol,
Thanks for finding the reason that haskell was being rebuilt. The tests for the `unordered-containers` haskell module for i686 were hanging on my system (per https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2451633192) and I'd not been able to work out why haskell was involved. Previously I had added an overlay that disabled the tests for `unordered-containers` and `hackage-security`, but it still required a lot of unnecessary building of stuff.

I finally got time to test this today and can confirm that everything builds without pulling in haskell and the game is playable on my system.

I don't know why the game refuses to run on your system although I'll note that I'm still using X11. Could it be worth temporarily renaming `~/.etlegacy` to see if it works with a fresh profile (if you haven't already). If not, maybe it would be worth asking in the ET: Legacy discord. There are some pretty helpful people there including game devs.

Re the i686 build in general, I have been building and playing the 32-bit game via `pkgsi686Linux.etlegacy` since we added it to nixpkgs. Now I am wondering if perhaps the 32-bit version isn't playable for everybody. I like the idea of an alternative to having to use `pkgsi686Linux.etlegacy`, as many people who aren't familiar with the game may naively install the 64-bit version and wonder why they can't join the same servers as most players and/or their friends, or play the 32-bit mods that are popular.

Incidentally, not sure if you saw my email, but I created a flake for ETe (Enemy Territory: Evolved) which is popular amongst people who play ET: Fortress and some other mods, and is claimed to have better performance than ET: Legacy which would be useful for my 2013 PC. I was thinking that since the assets are generic to ET rather than specific to ET: Legacy, perhaps the package `etlegacy-assets` should be renamed to `et-assets`, as there are multiple ET clients.
