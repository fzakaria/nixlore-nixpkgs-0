From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 23:20:37 +0000
Message-ID: <514587.rc3171342045@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168301332@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168301332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3171342045
X-GitHub-Login: reckenrode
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

> I (personally) would not be remotely comfortable at all vibecoding/LLM-assisted-coding stuff into `lib`. That feels like real, critical code that touches a lot of other people and a lot of other packages.
> 
> And to be clear, I am not suggesting lobbing a package into Nixpkgs with no maintainer. I'm happy to maintain the package, just the initial process of writing that initial build script is so painful for some projects that it's a huge barrier to packaging, because the iteration time is so long.
> 
> If I fail (which I'm not sure changes depending on whether that initial setup was LLM-driven or not)? Nixpkgs as a project can remove 1 dir from the codebase, there's no painful migration involved, it's as if I never arrived at the scene.
> 
> I am not saying if this is right or wrong, curious for perspectives, that's all.

Thanks for the clarification, and my apologies for implying that you might be suggesting adding packages without maintaining them. Given the clarification, I still wouldn’t want to make a distinction. If we did, I’d want those exceptions enumerated (e.g., this path or that package have special rules), but I’d rather not.

My reasoning is that if the proposed policy isn’t good enough to keep the quality of code in those critical packages high enough, then it’s probably also not good enough for those peripheral packages. We ought to be tracking those problems regardless (to inform any changes needed to the policy), but things fall through the cracks sometimes.
