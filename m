From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove Mesa dependencies
Date: Sun, 10 May 2026 14:40:13 +0000
Message-ID: <518611.r4259489673@nixpkgs.nixlore.dev>
In-Reply-To: <518611@nixpkgs.nixlore.dev>
References: <518611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518611#pullrequestreview-4259489673
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be of no harm to `zoom-us`.

I rebased onto [a commit that Hydra recently tried to build](https://github.com/NixOS/nixpkgs/pull/516065/commits/ff9950b8cb2b64506c30b2c49b015e4e8c4f22d1), then

*   built `zoom-us.tests` (the one remaining test), without problems.
*   built `zoom-us` and started it on my machine (NixOS 25.11 / Intel GFX / X11).  It started without problems.

Note that I included `mesa` to mitigate the error discussed here https://github.com/NixOS/nixpkgs/commit/f8a7f3e34c848b9f6c76aab9f5bb2ed57a13f634#commitcomment-184827052 (that link also for reference here).

Given that it seems to work on my machine as well as inside the vm test, it should be alright without `mesa`.  The other (non-vm) test is also no longer necessary I think.

Thanks for the [clarification](https://github.com/NixOS/nixpkgs/pull/518611#issuecomment-4415444912), @K900 .  I suggest to put that in the pull request's text to make it more discoverable for other contributors -- unless there is an even better place (somewhere in nixpkgs documentation, possibly? or `mesa`'s `longDescription`?).

---

Note that this approval only concerns `zoom-us`.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
