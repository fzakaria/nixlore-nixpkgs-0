From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Wed, 14 Jan 2026 04:22:14 +0000
Message-ID: <473846.c3747628914@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3747628914
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that worked! It's likely that the libfilezilla failure is a red herring since the first and second runs of srcbot also failed to build it. Seems like the mirror is flakey.

Also: the link base used by srcbot for the logs is wrong. https://instance-20251227-2125.tail5ca7.ts.net/srcbot-srv/logs/473846_2/ is correct.

So maybe this can be merged at this point? This doesn't seem to introduce new build failures errors AFAICT.

> Side question - should an issue be opened for each false positive ?

I think only some of the packages need issues. Some of them are stale like nzbhydra2 (#478821) since this was run against commit 14e033ba. Others are red herrings classified as errors only because of the nondeterministic output:

```
error: derivation '/nix/store/9dyjp0a3wc6mzi6sha2l64v8fsgpd9n1-virtualbox-7.2.4.drv' may not be deterministic: output '/nix/store/rwzv97qami664b0vdmbrc0qck1ymir7s-virtualbox-7.2.4-modsrc' differs
```

This case shouldn't be flagged as failing I think. And others might have open PRs/issues already like [tika](https://github.com/NixOS/nixpkgs/pull/475620). +1 those that remain should have issues opened.
