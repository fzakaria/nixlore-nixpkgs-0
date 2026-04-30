From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 17:56:39 +0000
Message-ID: <514587.rc3169865453@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168301332@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168301332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3169865453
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

Thanks for the comments

> I don’t think there should be a distinction between core and leaf packages. It invites argument over how much or whether a package is core or leaf, and we should want contributors to take responsibility regardless. Ideally, someone who contributes a new package should also be willing to maintain it.

maybe core/leaf packages is the wrong term, I meant more like this distinction from @7c6f434c 

> And this is an important distinction: lib is a codebase with design and architecture, most packages are parts of a database even it somewhat pretend to be code.

I (personally) would not be remotely comfortable at all vibecoding/LLM-assisted-coding stuff into `lib`. That feels like real, critical code that touches a lot of other people and a lot of other packages.

And to be clear, I am not suggesting lobbing a package into Nixpkgs with no maintainer. I'm happy to maintain the package, just the initial process of writing that initial build script is so painful for some projects that it's a huge barrier to packaging, because the iteration time is so long.

If I fail (which I'm not sure changes depending on whether that initial setup was LLM-driven or not)? Nixpkgs as a project can remove 1 dir from the codebase, there's no painful migration involved, it's as if I never arrived at the scene.

I am not saying if this is right or wrong, curious for perspectives, that's all.

---

>  it's always better to learn stuff yourself than pretend to know more than you actually know. say, you package doesn't include something one considers important (like systemd units or shell completions), they reach out to you, but you're clueless about that exact aspect because you vibe-coded it. would it be a good situation for you and them

To be fair, it's not that I don't understand things, or am suggesting not learning, but some projects just have such nasty build scripts/systems.
My actual knowledge of fundamentals like systemd units, `.desktop` files, etc is good. My understanding of how Nix is structured is good.
My day-to-day practice is a little weak because I don't live and breathe Nix every day, but it's enough to get by for writing NixOS and home-manager configurations with basic abstractions, plus packaging the software that I author.

My experience of packaging *weird* projects with *weird* build scripts/environments/requirements and dependencies is arguably the limiting factor; but I will not be doing that enough to be able to materially 'learn' anything — if I've already tried to package something (and I genuinely mean tried) and I can't find enough reference material already in Nixpkgs and I still can't convince upstream's tools to work. To an extent it's sort of just busywork.
