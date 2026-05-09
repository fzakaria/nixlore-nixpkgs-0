From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yadm: allow omitting some dependencies
Date: Sat, 09 May 2026 15:01:37 +0000
Message-ID: <516675.r4257931679@nixpkgs.nixlore.dev>
In-Reply-To: <516675@nixpkgs.nixlore.dev>
References: <516675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516675#pullrequestreview-4257931679
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the PR (and for adding yourself as maintainer). Makes sense to me, looks right, and I've confirmed via nixpkgs-review on aarch64-darwin.

> Dropped the addition of `yadmMinimal` to please CI. Otherwise it complains that a new package does not set `__structuredAttrs` & `strictDeps`. Properly fixing that probably requires changes to `resholve.mkDerivation`

I think this would, in theory, come with https://github.com/abathur/resholve/issues/107. I was hoping it'd come ~free with lib.extendMkDerivation, but the inner/outer derivation resholve uses apparently complicates it. (I'll take a look at that next, I guess, but I'm not sure I'll have any lightbulb moments that others who've looked didn't have. I'll cross-link if I'm able to come up with something.)

---

Edit: for posterity I will note that I was a little puzzled by nixpkgs-review wanting to run a presumably unrelated build when I checked this out. I don't see how this had anything to do with what you did, but I'll leave the breadcrumb just in case it comes up later:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516675`

---
### `aarch64-darwin`

- tests.config-nix-unit
- yadm

Reviewed-by: abathur <abathur@users.noreply.github.com>
