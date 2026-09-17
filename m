From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2024)
Date: Thu, 17 Sep 2026 22:08:30 +0000
Message-ID: <563346.c5721887696@nixpkgs.nixlore.dev>
In-Reply-To: <563346@nixpkgs.nixlore.dev>
References: <563346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563346#issuecomment-5721887696
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did you find these cases? manually or by scripting?

I found these mostly manually by looking through the https://zh.fail/ logs. I gathered all the Darwin failures, sorted them by the highest probability of a long-term failure (darwin-only failures, or darwin + aarch64-linux) to double check, and then sorted by the last successful build.

I actually did this last year when I was more active. Now that I'm getting back into it, I just picked up where I left off and checked which ones were still failing (which turned out to be almost all of them).

I still have these similar PRs in need of review/merge and a tracking issue:

- https://github.com/NixOS/nixpkgs/pull/563314
- https://github.com/NixOS/nixpkgs/pull/563737 (I have about 40–60 failures to include in future PRs, but I didn't want to overload a single PR)
- https://github.com/NixOS/nixpkgs/issues/563742 (these ~320 aren't necessarily broken, they might just need patches, meta.platforms limits, or further investigation)
- https://github.com/NixOS/nixpkgs/pull/459465 (I need to revisit this one...)

And these have already been merged:

- https://github.com/NixOS/nixpkgs/pull/563295
- https://github.com/NixOS/nixpkgs/pull/458861
- https://github.com/NixOS/nixpkgs/pull/458798

I probably should look into automating this check, but I need to get more familiar with Hydra first before hammering it. I was actually talking with @Sigmanificient about this on Matrix, but I believe we will only need to deal with relatively recent darwin failures after this batch. I do wonder if aarch64-linux have similar cases.

Thank you! :)
