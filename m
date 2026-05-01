From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 21:02:05 +0000
Message-ID: <514587.rc3175209629@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3165960942@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3165960942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3175209629
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
> [...]
> +Before submission, they are expected to establish a reasonable level of understanding of the contribution and belief in its correctness.
> +Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately.
> +A contributor submitting a contribution intended for inclusion in Nixpkgs is also responsible for ensuring that it is [appropriately licensed](https://github.com/NixOS/nixpkgs/blob/master/COPYING) and credited, and not encumbered by any incompatible copyright.
> +
> +When output from automated tooling is used in contributions, a contributor must establish confidence in that output.
> +This can be achieved by establishing confidence in the correctness of the tooling’s logic, manual review of the included output, or using further automation to verify the output (e.g. programmatically checking whether a refactor avoids causing rebuilds).
> +As the inner workings of LLM‐based AI tools cannot be sufficiently understood at present, only the latter two options are available when those are used.
> +When automation is used to verify output, the verification tooling itself must be disclosed and reviewed in line with this policy.

I agree that this method is not wholly reliable, but I’m not sure that reading the diff is either, in the limit of [underhanded code](https://en.wikipedia.org/wiki/Underhanded_C_Contest). I would say that this is what we have reviewers for – we can’t assume that every contribution we get is correct or even non‐malicious, and so we try to have a second pair of eyes on changes, while accepting that that won’t necessarily catch everything. The keyword is “second”, though; we can at least establish a baseline of the contributor having done something to gain confidence in it, if they’re acting in good faith, regardless of whether automation was used or not.

These considerations apply to treewide refactors in general, many of which are too big for anyone to practically deeply and exhaustively review their entire diff by hand, which was our motivation for mentioning automated validation here – we’ve had both successful and unsuccessful automated treewides in the past that has correlated strongly with the amount of mechanical validation. I’ve merged at least one large partially‐automated, partially‐manual treewide that would have been intractable to write or verify fully by hand, based largely on automated review (https://github.com/NixOS/nixpkgs/pull/398707#issuecomment-2816914489).

Since this criteria is just covering what needs to be done before *proposing* a change, and we explicitly state that “Automation without any manual review must not be used as the sole arbiter of whether to merge a change” and “Everyone who submits a contribution to Nixpkgs is responsible for it”, I believe it doesn’t have to be perfect, and for certain types of change I believe automatic checking does better than manual review; I won’t say that a refactor being labelled as causing zero rebuilds is proof that it’s correct, but I think it’s at least reasonably strong evidence for the expected level of risk, and there’s certainly been many cases where I intended for a refactor to be zero rebuilds but found out it wasn’t and had to correct it.
