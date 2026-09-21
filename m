From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple issues in Ceph<20.2.4
Date: Mon, 21 Sep 2026 23:17:31 +0000
Message-ID: <560235.c5768835314@nixpkgs.nixlore.dev>
In-Reply-To: <560235@nixpkgs.nixlore.dev>
References: <560235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560235#issuecomment-5768835314
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's PR n°1 [ceph: 20.2.3 -> 20.2.4](https://redirect.github.com/NixOS/nixpkgs/pull/554686)
> and there's PR n°2 [ceph: 20.2.3 -> 20.2.4 n°2](https://redirect.github.com/NixOS/nixpkgs/pull/560576)

> ... are their the same ? or which one are we doing ? do we close one or the other ?

№1 includes changes to the tests that make them pass, in regards to the *aes256k* issue by disabling the warnings.
№2 includes changes to the tests which switch most machinery to use *aes256k* avoiding the warnings altogether.

№2 also consolidates some of the older tests by integrating the extra bits they test into the two tests that should cover everything eventually (which they don't right now, but that's the plan anyway).

As [I stated earlier; I'm not picky about which PR we choose](#issuecomment-5560205413), although I'd be lying if I didn't say I'd prefer the one I opened, otherwise I wouldn't have opened it.

> there's tests [Add NixOS VM tests](https://redirect.github.com/NixOS/nixpkgs/issues/420491)

That's an issue, not a PR.
It exists to remind me to eventually write some more testing to cover all parts of Ceph that are in use by NixOS users *eventually*.
It's not relevant to the update.

> with also PR n°2 having this test failure mentioned ? [Build failure: python3Packages.django_{5,6}](https://redirect.github.com/NixOS/nixpkgs/issues/563267)

That's just a flaky test that makes it a bit annoying to build locally.
It did pop up while testing, but it's unrelated (and also had both PRs merged recently so I closed it).

---

If you want to move either of the PRs forward, [use *nixpkgs-review*](https://github.com/Mic92/nixpkgs-review#usage) on the one you prefer I guess.

*Edit*: I mean.… if you have the means to do so. Ceph does eat a lot of resources so if you don't have the means to run it, that's fine.

---

@nh2: any preference on how to proceed?
If you don't have the capacity or inclination to review my PR currently you could merge your own.
It does have review comments from me, but it looks like they were largely cosmetic anyway.

Since I'm not a committer I can't actually merge anything ^^"
