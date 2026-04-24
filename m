From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index-unwrapped: 0.1.9-unstable-2026-02-05 -> 0.1.9-unstable-2026-04-20
Date: Fri, 24 Apr 2026 17:34:27 +0000
Message-ID: <512954.c4315116847@nixpkgs.nixlore.dev>
In-Reply-To: <512954@nixpkgs.nixlore.dev>
References: <512954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512954#issuecomment-4315116847
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Just so you know, I am not in nixpkgs-committers so I can't help with merging this anyway so here is my rant instead)

Yes, you are correct.
But that **also** means that it's crucially important to finally make a proper nix-index patch release too.
And every time nixpkgs HAS TO **manually** update this package to a master commit to get **critical bugfixes** into user's hands is a great opportunity to remind the maintainers of nix-index that there is a problem without constantly harassing them about it.
And that problem is that nix-index stopped making releases for some reason.

There are now at least 2 issues (nushell script and nodePackages) that were fixed since the latest release but those fixes are treated as if they are in limbo by people (as seen in https://github.com/nix-community/nix-index-database/pull/164) because they were not released.
Releases are important to signal that something is ready to use, distribute and be relied upon.
There is a reason why releases and https://semver.org/ exists and everyone doesn't just follow `main` unless this is a deliberate release cycle choice.

Take a look at https://github.com/NixOS/nixpkgs/pull/512024 this nixpkgs package pointed to a mirror on github that stopped making releases and as a result even if this package had a r-ryantm updater script because people expect a project to make releases it wouldn't trigger an update ever. The fix in 1.2.5 would have never reached nixpkgs if I or someone else who noticed this had not intervened and who knows how many time would pass before it would be noticed. The reason why in this case releases stopped happening is different from nix-index but the consequences are the same, you get the point.

Even https://github.com/danielmiessler/fabric, a project that does not care about semantic versioning and got lazy making manual releases because of the fast paced development cycle still at least automatically increments a patch version and makes a new release on every commit via CI.

The root problem is that nix-index doesn't seem to want to make releases anymore for some reason.
If this package had a r-ryantm update script and nix-index was making timely patch releases for bug fixes you wouldn't have to make this PR at all, the existing and expected release distribution structure would be utilized properly.

I spent a long time waiting for a mystical nix-index release to eventually drop and fix nix-index integration with nushell for me but it never did so I gave up on hoping for a release and made a PR to nixpkgs to abandon releases for this package and build from main branch commits instead but if it was stated somewhere that there won't be any releases for the next 2 years for some reason I would have made that PR sooner and would have brought the fix to all nushell users sooner.
