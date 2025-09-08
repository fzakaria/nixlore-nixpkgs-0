From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 19:58:10 +0000
Message-ID: <441204.c3267743558@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3267743558
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess there would not be more than one additional step to reach fixed point because the transitively‐broken criterion already catches the whole tree, though.

Yeah, I see what you mean. Your second step would essentially be: "broken and missing a dependency" compared to "broken and outdated for 5 years" what we did in the first pass.

> Or is the idea that they might stop depending on those packages that have been dead for years?

Yes, precisely that was my thought. Whatever cutoff in time we take, the assumption is "not updated within X == dead". The flip side is, that if there was a "recent enough" update, we consider it a possible outcome that the package will be updated in any form. *one* of the updates could be the removal of an old, outdated, broken dependency. If that's the case, i would like to catch these packages automatically, by running `unbreak.nu` on them eventually. I can only run that on the broken, but not excluded, packages.
