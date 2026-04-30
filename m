From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 13:35:29 +0000
Message-ID: <514587.rc3168301332@nixpkgs.nixlore.dev>
In-Reply-To: <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.patch.e0962eb971d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3168301332
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately.
> +A contributor submitting a contribution intended for inclusion in Nixpkgs is also responsible for ensuring that it is [appropriately licensed](https://github.com/NixOS/nixpkgs/blob/master/COPYING) and credited, and not encumbered by any incompatible copyright.
> +
> +When output from automated tooling is used in contributions, a contributor must establish confidence in that output.
> +This can be achieved by establishing confidence in the correctness of the tooling’s logic, manual review of the included output, or using further automation to verify the output (e.g. programmatically checking whether a refactor avoids causing rebuilds).
> +As the inner workings of LLM‐based AI tools cannot be sufficiently understood at present, only the latter two options are available when those are used.
> +When automation is used to verify output, the verification tooling itself must be disclosed and reviewed in line with this policy.
> +

Not sure where to leave this thread as it's not entirely 100% on topic to other threads, but wondering if there should be distinctions between core code and leaf code like the package definitions, in terms of (principally) LLM-generating it and the impact it has on other people in terms of maintenance later on.

A few months ago (when I had a subscription as a trial) I used an LLM to package some software in NixOS. These packages, I'd already tried to write by hand a year or two ago, but gave up because of the amount of trial and error involved.
(Each build takes so long and if you make one tiny mistake you have to try again)
I don't have time to try that many permutations of a build so I gave up.

Well, LLMs changed that — I was able to pose the problem to an LLM and wake up in the morning with a working package.
The package code works (I can run the programme), it *makes sense* to me, though I didn't write any of it.
I have permuted it a bit to see exactly why each non-trivial part of the definition is needed, to get a better understanding, but I'll never be able to claim with a straight face that I *wrote* it.

Should I be allowed, encouraged or discouraged to submit this package for inclusion? (So far I have not, I want to be respectful)

Plus points:
- Other people have requested the package in an issue. It'd be actually helping people to run software they want to run.
- If my submission is harmful, it's only a package, at the leaf of the code graph, it's not really inconveniencing anyone, is it? (It feels like it'd be different if it's part of `nixpkgs.lib`)
- With my middling understanding of Nix and Nixpkgs norms, it seems OK (I'm not proposing submitting it blind). I'm not *clueless* about how to build software and about how Nix works.

Negative points:
- I don't want to force people to review this if they don't like the idea.
- Arguably I still don't have the full experience of having written this, so I'm winging it a bit. (But to an extent, if I was just bashing my head against the keyboard trying to package this, I'm not sure I'd be faring much better.)
- How does anyone else know I'm not clueless :)
