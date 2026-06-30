From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 30 Jun 2026 16:43:11 +0000
Message-ID: <535735.c4845855579@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4845855579
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for explaining in high detail why stdenv changes go through staging...
> 
> At a cursory glance, this seems like a rebasing of pennae's original implementation #207893. I'm sure this PR is much more than that, but it's hard to tell since the PR description and the arxiv publication present the whole thing as novel work and omit references to the originals (e.g. searching the pdf for "atry", "yang", "oxij", or "pennae" yields no matches, to give just a handful of examples; I'm sure @fzakaria will address these mishaps). I'm going to guess that some of the TODO items from the previous implementation were addressed, but again it's going to take a bit more effort which of the tests address which TODO items, which tests are newly discovered requirements, and which TODO items were dismissed.
> 
> I very much want pennae's per-DSO solution adopted in Nixpkgs! However, whoever volunteers to take charge of this effort will obviously need to prepare an analysis of why the previous attempts were stalled, and to address those reasons:
> 
> * E.g. "we dismiss amjoseph's [glibc: Add a NIX_LD_SO_CACHE environment variable to glibc #248777 (comment)](https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1687132699) because pennae's solution does not rely on `getenv`; we assume we're not creating new security risks"
> * E.g. "we acknowledged [glibc: Add a NIX_LD_SO_CACHE environment variable to glibc #248777 (comment)](https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1782462855) and presented the patch to glibc maintainers for feedback first"
> * "We ack./dismiss [glibc: implement `LD_FALLBACK_PATH` environment variable #248547 (comment)](https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1694483649) and (choose not to) introduce the patch as opt-in"
> * "We'll be able to close LD_FALLBACK_PATH and NIX_LD_SO_CACHE PRs because these use-cases reduce to per-DSO cache as [...], except when [...], which are use-cases we are willing to dismiss"
> * ...
> 
> It's also concerning that [NixOS/patchelf#647](https://github.com/NixOS/patchelf/pull/647) was merged before the Nixpkgs PR because [the description suffers from the same attribution issues, and because] from what I've heard patchelf is generally speaking "always somewhat broken" in terms of arithmetics (paddings, offsets), and so Nixpkgs is its actual comprehensive test-suite...
> 
> @domenkozar, I'm sure all of these points are obvious to you. You must've just gotten distracted for a moment there, somehow? No matter now.

FWIW my authorship of https://arxiv.org/abs/2211.05118 was the novel work in how it approached the solution via absolute paths.
Similarly, the stat storm problem was also identified by Ludovic Courtès https://guix.gnu.org/pt/blog/2021/taming-the-stat-storm-with-a-loader-cache/ in 2021.

Edit:
Personally, I find the tone of your response pretty condescending. I'm sharing because if that's not your intention, it might be useful for you to know. If it was your intention, well you nailed it.
