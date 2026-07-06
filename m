From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Mon, 06 Jul 2026 08:22:24 +0000
Message-ID: <538502.c4890628869@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4890628869
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: I think nixos-render-docs should support both syntaxes, at least in the medium term, and potentially indefinitely. Whether the NixOS organisation (or Nixpkgs specifically) should standardize on one syntax is a separate question, but I agree it seems a good idea.

If the recommended style changes, I'd expect that to be enforced through repository policy (e.g., CI/linting), rather than by making the parser reject otherwise valid input. But, if we ever do decide to remove fenced-div admonition support from nixos-render-docs, I'd expect that to be a long-term process with warnings and a migration period for downstream users.

---

Further elaboration
I think this discussion is touching on three separate questions:

1. What syntax should nixos-render-docs understand.
2. What syntax the NixOS documentation standard should recommend or require.
3. Whether and how existing documentation should be migrated.

This PR only really needs to answer the first question.

I don't think the answer to (1) needs to constrain the answer to (2). nixos-render-docs *is* the canonical renderer for Nixpkgs, but it's also a reusable tool used by downstream projects. Because of that, I think it's valuable for it to accept a broader range of valid input than the NixOS documentation standard or Nixpkgs necessarily recommends.

For example:

1. Existing NixOS documentation already uses fenced divs.
2. Some Nixpkgs `README.md` and `CONTRIBUTING.md` files, intended to be rendered by GitHub, naturally use GFM alerts.
3. Out-of-tree documents may use either syntax, though I expect many GitHub-hosted repositories to prefer GFM alerts.

If the documentation team decides that GFM alerts should become the preferred style across NixOS repositories, I'd happily endorse that. Likewise, if Nixpkgs decides to adopt that recommendation, I'd expect that to be documented and (if appropriate) enforced through policy or linting.

But don't think this PR is the place to make that decision. I'd be perfectly happy if the outcome of this PR were: _nixos-render-docs accepts both fenced-div and GFM admonitions._

...followed later by a separate discussion about the preferred authoring style, and, if needed, a gradual migration plan.

The main downside of accepting both syntaxes is that contributors may encounter both. However, that's already true today: people writing documentation to be rendered by GitHub use GFM alerts, while people writing documentation consumed by nixos-render-docs currently use fenced divs.

By contrast, accepting both syntaxes has several advantages:

1. It decouples parser capabilities from documentation policy.
2. It allows the preferred style to evolve over time without requiring an atomic tree-wide migration.
3. It avoids breaking downstream, out-of-tree documents that already use fenced-div admonitions.
4. It keeps the parser flexible. Markdown already permits multiple equivalent representations for many constructs (for example `_emphasis_` and `*emphasis*`), so supporting multiple admonition syntaxes doesn't seem out of place. If, in future, there were good reasons to support additional admonition syntaxes (such as remark's extended syntax), that could be evaluated independently of whichever style the NixOS documentation standard recommends.
