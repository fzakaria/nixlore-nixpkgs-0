From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Mon, 19 Jan 2026 10:08:27 +0000
Message-ID: <479442.c3767497689@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3767497689
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the weird symlink behavior the bash code had, even though that behavior didn't really make sense to me (until I tested it later for fun and found it is necessary).

Yeah, there’s a few instances of “copy the symlink file verbatim” to preserve the original (possibly relative) target and not introduce another indirection. Though I’m not sure this is what you are referencing.

But that’s why I mean we shouldn’t change behavior because there’s so many combinations of upstream unit files that can happen.

A counterpoint to this is that if you look at the git blame and ignore the formatting commit, most of the bash code was written 10 years ago by Eelco and has not been touched since, so there must be some improvements that can be made.
However, I’d prefer if that is done in a separate step from the speedup.
Because the important part is the speedup, refactoring basically only gives us the chance to break something. The code is already relatively straightforward, if a little verbose.
