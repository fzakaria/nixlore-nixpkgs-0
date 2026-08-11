From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Tue, 11 Aug 2026 20:05:39 +0000
Message-ID: <542722.c5258237555@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5258237555
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Let me ask the question differently: since which rev does glasgow need nextpnr > 0.10, so we know up until which rev we can bump before further bumping is blocked until nextpnr is updated? Or are the bugs already present in the code currently in nixpkgs?
> 
> That is the wrong question to ask. Glasgow revC hardware continues to work with essentially any nextpnr version since 0.1 (that's the current declared pyproject.toml version). Glasgow revD hardware requires 0.10-88+ (in practice, 0.11+).

Ok. In that case, bumping nextpnr in nixpkgs is very desirable for revD hardware, but not a blocker for common functionality in glasgow. Thanks for the clarification.

The version requirement is not linear nor is it expressible as a singular constraint on the nextpnr source package, since nextpnr is really a half dozen mostly-unrelated codebases that happen to live in the same monorepo. Not being able to express this requirement is a NixOS limitation.

No, it's a limitation of the way nextpnr is packaged in nixpkgs, which is probably what the maintainers can do with the time they can put into it. I'm sure they don't mind PRs to split things a bit further if it makes things less tightly coupled and updates easier ;-)

> > Due to the lack of releases or other signals when a bump should happen, I've only been bumping glasgow sporadically.
> 
> There are no specific times when a bump _should_ happen. Improvements are delivered continuously on a rolling basis. For example, instead of a legacy vendor approach where firmware is written once per hardware revision and then modified never, recently I've put in a lot of effort to make sure that latest firmware works everywhere, even on revB devices that are mainly of historical interest. Not being able to express this schedule is a NixOS limitation.
> 
> The right way to handle this would be a weekly cronjob; the only times when a person might need to pay attention is when the dependencies in `pyproject.toml` change. I could make a cronjob that cuts a release every week but I'm not sure you would find that helpful.

We have this tooling in nixpkgs, r-ryantm. It periodically runs update scripts for all packages. Those normally work on tags (which is why it didn't PR anything for glasgow), but they can also be updated to pick any rev.

Though so far the updating couldn't fully be automated, finding the right commit id that's baked into the firmware, and pdm version string, was done manually. And sometimes other changes required manual tweaks to the expression.

> > With nixpkgs, at least everyone with a github account can send PRs to also update whenever it makes sense.
> 
> I could also just automate bumping it in nixpkgs.

See my paragraph above. I'm generally open to more help with packaging.
