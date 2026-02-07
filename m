From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Sat, 07 Feb 2026 21:00:45 +0000
Message-ID: <485742.c3865451252@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3865451252
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to consider how to handle packages that don't have a sensible version. E.g. derivations that aren't directly packaging some out-of-tree project or are composed of multiple distinct projects.

Typically `name` vs `pname`+`version` provides this semantic difference.

I wonder if the goal should be rephrased as "set `pname` and `version` for all packages that have a version" rather than the broader "all packages [full stop]"?

I don't have any clean examples to hand, other than non-package derivations like hooks (already [mentioned above](https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3829648626)).

#487791 (nixfmt-tree) does kinda fall into this category: it combines `treefmt` and `nixfmt` and deliberately avoids using either's `version` attr, as semantically it is a distinct package that does not itself have a version.
