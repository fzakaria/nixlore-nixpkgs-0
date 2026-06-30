From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 30 Jun 2026 16:40:49 +0000
Message-ID: <535735.c4845837302@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4845837302
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for explaining in high detail why stdenv changes go through staging...
> 
> At a cursory glance, this seems like a rebasing of pennae's original implementation #207893. I'm sure this PR is much more than that, but it's hard to tell since the PR description and the arxiv publication present the whole thing as novel work and omit references to the originals (e.g. searching the pdf for "atry", "yang", "oxij", or "pennae" yields no matches, to give just a handful of examples; I'm sure @fzakaria will address these mishaps). I'm going to guess that some of the TODO items from the previous implementation were addressed, but again it's going to take a bit more effort which of the tests address which TODO items, which tests are newly discovered requirements, and which TODO items were dismissed.
> 

You have not read carefully the work it seems, if you look at the commit you'll see it's co-authored by pennae and they are part of the commit description and [mentioned in the blog](https://devenv.sh/blog/2026/06/26/making-devenv-start-fast-and-the-whole-nixpkgs-with-it/#approach-3-a-per-dso-resolution-cache-in-an-elf-note).

About the blog post written by Farid, hopefully we can agree it's out of scope for this PR.

I suggest you take a look at the changes before taking guesses :)

> I very much want pennae's per-DSO solution adopted in Nixpkgs! However, whoever volunteers to take charge of this effort will obviously need to prepare an analysis of why the previous attempts were stalled, and to address those reasons:
> 

This is what I worked on whole week at Tacosprint and wrote [blog post about it](https://devenv.sh/blog/2026/06/26/making-devenv-start-fast-and-the-whole-nixpkgs-with-it/) I highly encourage you to read it as we compare different approaches. I also mention at the end I'm committing to addressing constructive feedback to the changes.

> * E.g. "we dismiss amjoseph's [glibc: Add a NIX_LD_SO_CACHE environment variable to glibc #248777 (comment)](https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1687132699) because pennae's solution does not rely on `getenv`; we assume we're not creating new security risks"

`ldcache.patch` reads no environment variable. Have you read the diff? The note is read from the loaded binary's own PT_NOTE. Nothing to add to unsecvars.h; no setuid env surface.

> * E.g. "we acknowledged [glibc: Add a NIX_LD_SO_CACHE environment variable to glibc #248777 (comment)](https://github.com/NixOS/nixpkgs/pull/248777#issuecomment-1782462855) and presented the patch to glibc maintainers for feedback first"

I know I'm repeating myself but in the blog post I explain we can upstream to glibc once we have battle tested this in nixpkgs first.

> * "We ack./dismiss [glibc: implement `LD_FALLBACK_PATH` environment variable #248547 (comment)](https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1694483649) and (choose not to) introduce the patch as opt-in"

Opt-in nature of this patch means you don't get the benefits of the work.

> * "We'll be able to close LD_FALLBACK_PATH and NIX_LD_SO_CACHE PRs because these use-cases reduce to per-DSO cache as [...], except when [...], which are use-cases we are willing to dismiss"

You're comparing two a completely different approaches that I mention in the blog post as suboptimal, so how do you expect me to defend its design?
 
> It's also concerning that [NixOS/patchelf#647](https://github.com/NixOS/patchelf/pull/647) was merged before the Nixpkgs PR because [the description suffers from the same attribution issues, and because] from what I've heard patchelf is generally speaking "always somewhat broken" in terms of arithmetics (paddings, offsets), and so Nixpkgs is its actual comprehensive test-suite...

There's attribution if you open the PR, concerns about patchelf in general are out of scope here. 

If you have further comments about patchelf, please comment on that PR so we're not mixing everything together.

> 
> @domenkozar, I'm sure all of these points are obvious to you. You must've just gotten distracted for a moment there, somehow? No matter now.

I'd appreciate for the effort there, if you want to help further please read all the work contributed in details so I don't have to point out the obvious :heart:
