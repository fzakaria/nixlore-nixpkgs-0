From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Tue, 26 Aug 2025 17:05:56 +0000
Message-ID: <427145.c3225025357@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3225025357
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i.e. a rough estimate of 78k jobs. Also, you cause this rebuild on master and additionally on staging-next, so on average the impact would be somewhat more. The CI doesn't cover everything, e.g. NixOS tests, so I'm not sure there off the top of my head (IIRC shellcheck rebuilt many of them at some point; NixOS tests are surprisingly expensive for our Hydra).
> 
> EDIT: `staging*` tends to progress in about 25k jobs / day, roughly, less in the period when two stable NixOS versions are maintained. (the average will probably be significantly different for this rebuild, though)

Ok, yeah, that sounds too much right now.

Maybe we do indeed have a chance of doing this if we get rid of the ShellCheck dependencies, though? Aka by doing ShellCheck either in CI or in a passthru test, and not in `writeShellApplication` directly. Because of pandoc, this still wouldn't bring us all the way down to few enough rebuilds to have `haskell-updates` target master directly, I think, but maybe it would make the haskell-updates-next workflow more realistic?

I will investigate in that direction and report back.
