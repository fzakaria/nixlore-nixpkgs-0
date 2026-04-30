From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 14:45:42 +0000
Message-ID: <514587.rc3168767758@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3168301332@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3168301332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3168767758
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

> not applicable, package requests stopped being accepted about a year ago

The fact that we (correctly) do not care about non-contributing user package needs enough to track them does not mean that their needs do not exist at all.

> how Nix(pkgs) works

And also how it doesn't…

> say, you package doesn't include something one considers important (like systemd units or shell completions), they reach out to you, but you're clueless about that exact aspect because you vibe-coded it. would it be a good situation for you and them?

I am willing to explicitly claim, from experience, that having written a package that skips some parts of upstream stuff doesn't help me answer questions «how to add feature X that I don't care about for my use case» any.

> it's always better to learn stuff yourself than pretend to know more than you actually know.

To be honest, if someone did some mutation testing of the resulting package (which is an exception not the rule, with or without LLMs) I am no longer sure that they understand the result worse than after blindly fixing yet another error until things seem to work and ship-whatever happens.

Maybe the evidence of such mutation testing could be requested, however — in particular, because the error snippets would explain the package better.

> `nixpkgs.lib`

And this is an important distinction: `lib` is a codebase with design and architecture, most packages are parts of a _database_ even it somewhat pretend to be code.
