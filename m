From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify our stance on `nixpkgs-review`
Date: Fri, 18 Jul 2025 18:02:28 +0000
Message-ID: <426408.c3090254876@nixpkgs.nixlore.dev>
In-Reply-To: <426408@nixpkgs.nixlore.dev>
References: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3090254876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Some people simply can't run nixpkgs-review on their local machine due to memory limitations
>
> I don't understand why that's still being said. It's just wrong, imho. `nixpkgs-review` defaults to taking eval results from GitHub Actions and doesn't need much memory for that. Am I missing anything?

This is the case for `nixpkgs-review pr`, but the docs say to use `nixpkgs-review rev HEAD` which requires a local evaluation. Amending the docs to reccomend publishing PRs as a draft first, then running nixpkgs-review against it to leverage the GHA evaluations may be a good idea. :+1:

> > 3. Most PRs are for leaf packages, where dependencies aren't a concern
>
> Those with rebuilds linux=1 & darwin=1 are indeed fully tested by ofborg. With a bit of waiting, the ofborg results will be enough.

(Assuming the commit titles name the affected package correctly)

The `.dist` thing is only counted by nixpkgs-review, not the GHA eval AFAIK. So a `rebuilds: 1` label may result in 2 successes by nixpkgs-review.

---

I think endorsing nixpkgs-review-gha is a good idea, but we should in the same breath explain that it will consume their [action limits](https://docs.github.com/en/actions/reference/actions-limits) :+1:
