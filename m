From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 21:08:02 +0000
Message-ID: <443679.c3304568637@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#issuecomment-3304568637
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> right now this is how ruby and python ecosystems are, do you have examples in nixpkgs that doesn't use flat list of packages? Also they are not build dependencies, which is probably why single list is easier to implement

Python doesn't use a global list of packages which all have to resolve together, though. Two packages can depend on disjoint sets of versions of a third package with no problem, AFAIK. Which means unmaintained packages don't hold back the dependencies of other packages. Basically, if we move away from a single Gemfile being the source of truth we should be able to update every package separately, which should improve the recency of most packages and avoid weird downgrades.
