From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Mon, 08 Sep 2025 20:39:49 +0000
Message-ID: <441204.c3267941910@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3267941910
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, “is there any automated process for unexcluding a package?” was going to be one of my next questions. Though I question how useful it is to spend build resources on building the same dead things over and over.

You could look at it another way: if there are packages that we don’t consider “dead” that depend on other packages that we consider “dead and broken”, then it’s more likely that those “dead and broken” packages are broken because of a problem on our end, since other people are still using them (at least more recently than would count as “dead”). Thus we could exclude those packages from exclusion. OTOH, the fact that they’re broken in Nixpkgs is an indicator that Nixpkgs users don’t care about it, but it feels worth mentioning since you’re using Hackage releases as part of the metric to begin with. The more aggressive you make the timeline for being “dead”, the more this makes sense, I think.
