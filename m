From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Mon, 06 Jul 2026 10:59:28 +0000
Message-ID: <538502.c4892009319@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4892009319
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have the next documentation team meeting on Wednesday, I'll add it to the agenda.
>
> Otherwise this looks fine to me.

Awesome, thanks for the feedback! I'm looking forward to hearing what the docs team decides.

> Can we guard the `--gfm-admonitions` behind an argparse flag? I don't want the gfm syntax to make its ways into .md source files in nixpkgs yet, until there is a decision about the syntax direction.

I believe nixos-render-docs should accept both syntaxes regardless of policy. Adding additional "supported input syntax" flags increases complexity for users (passing extra flags) and the codebase (implementing said flags).

But I understand the concern: once GFM-parsing support exists, there is a risk GFM gets used before a policy exists, or in violation of a later policy decision. That risk is real, but I don't think it should be addressed by making parsing behaviour conditional. That would move nixos-render-docs toward being a policy-enforcer, which I don't think is a good fit. Fundamentally, it's a parser and renderer, not a CI linter.

For context, Nixpkgs already has documentation conventions that are not strictly enforced (e.g. one-sentence-per-line). These are handled through review and occasional cleanup, rather than enforcement in core tooling. I see this as the same category.

If we need enforcement, I'd expect that to live in a separate layer implemented by a separate PR. CI/linting is the natural place IMO; perhaps a treefmt-based markdown linter or similar.

TL;DR: my preference is to keep the parser permissive and handle policy enforcement separately, if/when that's needed.
