From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Tue, 11 Aug 2026 19:13:59 +0000
Message-ID: <542722.c5257700319@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5257700319
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me ask the question differently: since which rev does glasgow need nextpnr > 0.10, so we know up until which rev we can bump before further bumping is blocked until nextpnr is updated? Or are the bugs already present in the code currently in nixpkgs?

That is the wrong question to ask. Glasgow revC hardware continues to work with essentially any nextpnr version since 0.1 (that's the current declared pyproject.toml version). Glasgow revD hardware requires 0.10-88+ (in practice, 0.11+). The version requirement is not linear nor is it expressible as a singular constraint on the nextpnr source package, since nextpnr is really a half dozen mostly-unrelated codebases that happen to live in the same monorepo. Not being able to express this requirement is a NixOS limitation.

> Due to the lack of releases or other signals when a bump should happen, I've only been bumping glasgow sporadically.

There are no specific times when a bump *should* happen. Improvements are delivered continuously on a rolling basis. For example, instead of a legacy vendor approach where firmware is written once per hardware revision and then modified never, recently I've put in a lot of effort to make sure that latest firmware works everywhere, even on revB devices that are mainly of historical interest. Not being able to express this schedule is a NixOS limitation.

The right way to handle this would be a weekly cronjob; the only times when a person might need to pay attention is when the dependencies in `pyproject.toml` change. I could make a cronjob that cuts a release every week but I'm not sure you would find that helpful.

> With nixpkgs, at least everyone with a github account can send PRs to also update whenever it makes sense. 

I could also just automate bumping it in nixpkgs.
