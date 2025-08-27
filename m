From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: 0-unstable-2024-10-31 -> 0-unstable-2025-08-26
Date: Wed, 27 Aug 2025 21:43:26 +0000
Message-ID: <437389.c3229838818@nixpkgs.nixlore.dev>
In-Reply-To: <437389@nixpkgs.nixlore.dev>
References: <437389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437389#issuecomment-3229838818
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See [#437082 (comment)](https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3226920887). I think it makes more sense to drop the package, if it's only intended to be used as a dependency, but no other package depends on it. It could be re-introduced together with the first package using it.

I already pushed it because I assumed that being already in the repo would lead to build failures being detected early, thus the dependency being ready for git `master` when other packages follow.

Seems like I was wrong, as found by https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3226562410

Still, I think it's better to fix the infrastructure so maintainers get notified of build failures, rather than dropping the package. It contains `cipd`, which seems to be pulled as a binary blob by `nixpkgs` currently due to the perceived lack of a `nixpkgs` build. Thus clarifying the description in the hope the usefulness gets more obvious.
