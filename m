From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Fri, 01 May 2026 18:09:41 +0000
Message-ID: <513476.c4360844863@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4360844863
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either way, this PR doesn't change `warp` whatsoever, so out of scope?

Some of packages changed here *depend* on warp, but I can't build these either. That's because we're targeting haskell-updates, which does not have darwin builds in the cache. *If* this was targeting master, the target branch would already have warp built, yes.

The problem is that, it makes it really hard to verify the PR, when I first need to build warp manually all the time, going around the sandbox - then building the remainder of the PR with the sandbox...
