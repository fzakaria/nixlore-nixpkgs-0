From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: further performance cleanups
Date: Wed, 04 Nov 2026 15:43:38 +0000
Message-ID: <583020.r5770440607@nixpkgs.nixlore.dev>
In-Reply-To: <583020@nixpkgs.nixlore.dev>
References: <583020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583020#pullrequestreview-5770440607
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fully human review.

- d9cbd05 - LGTM, would use a prime instead of inlining
- 855f47f - LGTM, can go farther here by using genList instead of imap (for future)
- d9a395e - LGTM
- e2b35cb - LGTM after some staring
- cfffa65 - LGTM, nice win for readability
- 7e30e5e - LGTM, this "let binding for readability" is so nice but it harms the env and thunk counts due to where textually it is defined. I wish that the evaluator didn't have this property. 
- 4c38714 - :x: - there's an error regression here. I also didn't like this inlining. I (rather than claude) took a stab at it in 916f1a4c9663cadb757a95fdafd20bf3ec85baa4, ba3e857d4089c968f86e58b9f4873a4c165cd7e0, and 9d70e5b11af6398c13180aa0c8520251b9abbecc stacked on top of 7e30e5e. At least in Nix 2.35 `inherit (x) y` in an attrset is worse than `y = x.y` due to an additional env.
- a1d9b0d - nice win
- fe0374e - nice win
- d2a2a92 - hate that this is a win, LGTM
- 7f67de7 - LGTM
- 750b7c2 - LGTM

:x: on the review solely for the error prefix regression. You can cherry-pick or not the commits for the alternate path.
