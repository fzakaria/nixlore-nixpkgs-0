From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Fri, 01 May 2026 07:47:46 +0000
Message-ID: <514587.rc3172509154@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168301332@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168301332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3172509154
X-GitHub-Login: 7c6f434c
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

> say your package doesn't build, but you don't know how to debug the breakage

… looking at the ignorelist of LibreOffice tests that a few people tried to fix and nobody succeeded…

Packages just differ in how much effort and competence gives you what, and there are levels of effort and competence where using an LLM could probably help you improve your understanding by skipping the teaches-you-nothing parts of busywork, and there are levels of involvement and competence where using an LLM gives you both a worse expression and worse understanding, and there are combinations where you can get a better package and worse understanding or a worse package and better understanding, depending on how you use the tools…

> a distinction between core and leaf packages

Nixpkgs is pretty bad with making things binary that have many more intermediate states, and here it is also a spectrum which gradually shifts the trade-offs. The very core packages (even data-entry-style ones) have huge amount of downstream fallout when some previously documented case is not correctly reasoned about, so yeah, a riskier idea to apply LLMs there, but also these are the packages that unlike most others might get multiple competent and thorough reviews for a change. Typical packages gets less than one _thorough_ review per change.

And also we should be better at recognising levels of maintainer involvement: a leaf package that works better than nothing is fine, actually; if it gets dependents and some user of a dependent package considers improving the original dependency, we should be better at giving information whether this user already cares about the package more than the original maintainer. In which case maintenance handover will probably boost the amount of human thought invested above the threshold where LLMs might break more than they fix. 

> My reasoning is that if the proposed policy isn’t good enough to keep the quality of code in those critical packages high enough, then it’s probably also not good enough for those peripheral packages.

Quality is not to put in front of quality throne, quality is to improve people's experience, and it costs effort, and for more peripheral packages availability at bad quality is often the best effort-benefit trade-off.
