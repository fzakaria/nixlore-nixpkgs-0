From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 20:10:21 +0000
Message-ID: <441204.c3267791479@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3267791479
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, precisely that was my thought. Whatever cutoff in time we take, the assumption is "not updated within X == dead". The flip side is, that if there was a "recent enough" update, we consider it a possible outcome that the package will be updated in any form. _one_ of the updates could be the removal of an old, outdated, broken dependency. If that's the case, i would like to catch these packages automatically, by running `unbreak.nu` on them eventually. I can only run that on the broken, but not excluded, packages.

Although... I could probably rewrite the unbreak.nu script a bit. It could:
- flip "excluded" to "broken" temporarily.
- regenerate the hackage-packages file.
- run all the builds
- delete succeeding packages from either excluded or broken files

This way.. we'd have a semi-automated way of getting excluded packages back once they start building fine - and could be *much* more aggressive with the removal in the first place. Personally, I'd say we should be totally fine to exclude everything that is broken and not updated within *a year* or so.
