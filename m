From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Mon, 09 Nov 2026 15:24:34 +0000
Message-ID: <571984.r5828091925@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#pullrequestreview-5828091925
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the follow-up, @jmbaur :pray: and for getting the `.target` fix upstreamed. Everything from my first pass is addressed. I'm not deep enough into CHICKEN internals to vouch for the `chicken-install` patches themselves, but the Nix side reads well to me and the cross/native build matrix is convincing, so approving on that basis :+1:

A couple of non-blocking thoughts:
- With ~930 rebuilds this sits between the 500 and 1000 thresholds; since they're all eggs, `master` seems fine to me, but a committer _may_ prefer `staging`.
- The move of the runtime to `chicken.lib` and egg build files to `dev` could break out-of-tree derivations that reference those paths; a release-note line might be worthwhile.
- Nitpick: `crypt`'s override replaces `postPatch` where `bind`'s appends to it.

Reviewed-by: Xophmeister <Xophmeister@users.noreply.github.com>
