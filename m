From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Sat, 13 Sep 2025 10:53:38 +0000
Message-ID: <441204.c3288087063@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3288087063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think checking whether a broken package is deprecated is also a good shout, though a lot of deprecated packages are still necessary to build other things.

The way I understand "deprecation" to work on hackage, that is specific to a certain version. Although I remember having seen something else as well. I haven't found the right api endpoints to catch this stuff, yet. IIUC, the version specific deprecation is exposed as "preferred versions" or so? But maybe that's something else again.

As long as we remove the whole package without considering versions, this doesn't apply, yet.

In any case, I think deprecated packages will by definition not be updated anymore, so will end up in any time-related cutoff eventually.

> Can't we make exclusion a constraint? `exclude.nu` would record the version at the time of the exclusion, but hackage2nix would render the package again when a new version is released (i.e. the constraint no longer applies).
> 
> Having a script to clean up useless entries in excluded-packages.json sounds better than having to run a script to re-add packages periodically.

That sounds like a good idea, indeed - with the caveat(s) below.

> With this you could almost be very aggressive and remove most of the broken packages, though it would have the flaw that a Hackage metadata revision wouldn't resurrect a package.

True. And also, it would still be a problem with the transitive broken cases, that we are removing as well right now.

Example:
- foo depends on bar.
- bar is marked broken.
- foo is marked transitively broken.
- both foo and bar were updated in 2015 the last time.

The exclude script will now exclude both of them.

Now, bar is updated. We re-introduce it by either method (version constraints or periodic checks). It builds fine. But we don't know whether foo builds now or not - it is still excluded. I guess we would have to also include all direct reverse dependencies of `bar` in that case. But.. the same can also happen if `bar` was just broken, but never removed.

Ultimately... a script to run periodically to just include all packages temporarily and start building might be the simplest solution to this problem. It would catch all cases. Aka, my initial idea of rewriting `unbreak.nu`.
