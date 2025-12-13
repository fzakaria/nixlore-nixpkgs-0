From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovn: 25.09.0 -> 25.09.1
Date: Sat, 13 Dec 2025 05:10:20 +0000
Message-ID: <470037.c3648938630@nixpkgs.nixlore.dev>
In-Reply-To: <470037@nixpkgs.nixlore.dev>
References: <470037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470037#issuecomment-3648938630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` filters out the `index` lines, so `?full_index=1` is unnecessary. `fetchpatch2` doesn’t, because of a regression in the `patchutils` version it uses. `fetchpatch2` was added to support renames before that regression was realized. In my opinion, it is better to use `fetchpatch` wherever possible: when `fetchpatch` doesn’t work, your patch noticeably fails to apply, whereas `fetchpatch2`’s silent reproducibility pitfalls are easy to miss. We probably would not have called it `fetchpatch2` if we knew about that regression at the time. I believe it has since been fixed, so we could add a `fetchpatch3` with none of the drawbacks – but given how the last time went, we should really write a thorough test suite before doing so.

I wish the docs had not been recently changed to recommend `fetchpatch2` (they originally did so far more strongly without even mentioning the GitHub pitfall), I just haven’t had the time to propose a PR flipping the advice back around.
