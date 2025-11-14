From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages: fix rubocop
Date: Fri, 14 Nov 2025 16:52:55 +0000
Message-ID: <461517.c3533685935@nixpkgs.nixlore.dev>
In-Reply-To: <461517@nixpkgs.nixlore.dev>
References: <461517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461517#issuecomment-3533685935
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! :wave: 

I'll come back quickly with more to say, but I've been working on fixing the big regression thing that happened in rubyPackages, and ran your update through the regressions checker thing:

 - Version regression for specified gem "ethon", from "0.17.0" to "0.15.0"
 - Version regression for specified gem "rubyzip", from "3.1.0" to "2.4.1"
 - Version regression for non-specified gem "terminal-table", from "1.8.0" to "1.6.0"

FWIW, ~~not bad, but~~ I'll be opening a PR soon with a complete investigation about the whole thing.

**EDIT**: Actually, that's interesting and good: other than the rails-specific regressions in my fix, there would have been only an additional regression.

~~So other contributors: maybe hold off from merging this one for now, as I plan to open the PR within the next few hours.~~ There shouldn't be any problematic changes from this PR to my more in-depth one, regarding "new" regressions.

(Yes, it fixes rubocop.)

Note that these checks are against the *currently regressed* package set. I do not know if there would have been other consequences compared to the state before the big regressions.

* * *

**EDIT**: See #461637, from which I cherry-picked the maintainer script update, than your edits to the Gemfile, to get the regression check going.
