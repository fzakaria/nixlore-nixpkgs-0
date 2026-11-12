From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Thu, 12 Nov 2026 04:40:21 +0000
Message-ID: <571984.c6814719608@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#issuecomment-6814719608
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the follow-up, @jmbaur 🙏 and for getting the `.target` fix upstreamed. Everything from my first pass is addressed. I'm not deep enough into CHICKEN internals to vouch for the `chicken-install` patches themselves, but the Nix side reads well to me and the cross/native build matrix is convincing, so approving on that basis 👍
> 
> A couple of non-blocking thoughts:
> 
>     * With ~930 rebuilds this sits between the 500 and 1000 thresholds; since they're all eggs, `master` seems fine to me, but a committer _may_ prefer `staging`.
> 
>     * The move of the runtime to `chicken.lib` and egg build files to `dev` could break out-of-tree derivations that reference those paths; a release-note line might be worthwhile.
> 
>     * Nitpick: `crypt`'s override replaces `postPatch` where `bind`'s appends to it.

Thanks @Xophmeister, the `crypt` inconsistency is addressed and a release note is added!
