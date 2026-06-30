From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 30 Jun 2026 15:33:18 +0000
Message-ID: <535735.c4845264996@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4845264996
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for explaining in high detail why stdenv changes go through staging...

At a cursory glance, this seems like a rebasing of pennae's original implementation https://github.com/NixOS/nixpkgs/pull/207893. I'm sure this PR is much more than that, but it's __hard to tell__[^1] (EDIT: reference & emphasis added) since the PR description and the ~~arxiv~~ publication[^2] present the whole thing as novel work and omit references to the originals (e.g. searching the pdf for "atry", "yang", "oxij", "winterqt", or "pennae" yields no matches, to give just a handful of examples; I'm sure @fzakaria will address these mishaps). I'm going to guess that some of the TODO items from the previous implementation were addressed, but again it's going to take a bit more effort which of the tests address which TODO items, which tests are newly discovered requirements, and which TODO items were dismissed.

I very much want pennae's per-DSO solution adopted in Nixpkgs! However, whoever volunteers to take charge of this effort will obviously need to prepare an analysis of why the previous attempts were stalled, and to address those reasons:

- E.g. "we dismiss amjoseph's https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1687132699 [^3] because pennae's solution does not rely on `getenv`; we assume we're not creating new security risks"
- E.g. "we acknowledged https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1782462855 and presented the patch to glibc maintainers for feedback first"
- "We ack./dismiss https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1694483649 and (choose not to) introduce the patch as opt-in"
- "We'll be able to close `LD_FALLBACK_PATH` and `NIX_LD_SO_CACHE` PRs[^4] because these use-cases reduce to per-DSO cache as [...], except when [...], which are use-cases we are willing to dismiss"
- ...

It's also concerning that https://github.com/NixOS/patchelf/pull/647 was merged before the Nixpkgs PR because [the description suffers from the same attribution issues, and because] from what I've heard patchelf is generally speaking "always somewhat broken" in terms of arithmetics (paddings, offsets), and so Nixpkgs is its actual comprehensive test-suite...

@domenkozar, I'm sure all of these points are obvious to you. You must've just gotten distracted for a moment there, somehow? No matter now.

EDIT: In short, the unattainable-ideal PR description I'd have preferred to see is: "given pennae's unmerged work as the SOTA, we recognized such and such shortcomings, and did X and Y and Z which are the novel and independent part of the contribution"
EDIT: All of this is to say: this PR is clearly not ready for review.

[^1]: EDIT: Referring e.g. to https://www.aalto.fi/en/applications-instructions-and-guidelines/aalto-university-code-of-academic-integrity-and-handling-violations-thereof-in-force-until-31#10-3-3-misconduct-in-studying, and any other reference on the matter will reiterate the same points:

    > The reader must be able to distinguish between the independent contribution of the author and cited text (Carroll 2007, p. 18) [...]
    > [...]
    > The citing and referencing style should allow the reader to clearly distinguish the quotation from the independent contribution of the author
[^2]: EDIT: Referring to ["Attention, Nix, and Tacos..."](https://discourse.nixos.org/t/attention-nix-and-tacos-is-all-you-need/) published yesterday, and specifically not to the old stat-storm paper, nor to the paper co-authored with Ludovic. I incorrectly referred to it as an "arxiv submission", whereas it's only "being prepared for submission"
[^3]: EDIT: Another precedent (of many) of attempting to ship a glibc patch making the dynamic loader behaviour more NixOS-friendly
[^4]: Just some of the proposals trying to solve very closely related problems, also by modifying the ld.so logic, which makes their reviews applicable
