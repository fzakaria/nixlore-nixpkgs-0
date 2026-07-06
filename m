From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Mon, 06 Jul 2026 14:32:17 +0000
Message-ID: <538502.c4893991069@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4893991069
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we'd need another _parser_, at most another _tool_ that imports nrd as a library...

But yes, on reflection given how `nixos-render-docs` is the only piece in the Nixpkgs docs infrastructure that "sees" all markdown input, I agree it's the most practical place to perform linting for Nixpkgs documentation.

Where I'm still hesitant is configuring the *parsing* itself via flags like `--no-gfm-admonitions`. I'd prefer to keep the parsing layer simple and permissive (accepting any Markdown it understands), and have a separate configurable _linting_ layer that runs in the same process. That way we separate _"can this be parsed?"_ from _"does this conform to the Nixpkgs documentation policy?"_.

Something along the lines of:
* `--lint-profile nixpkgs`
* `--lint-rule no_gfm_alerts`
* `--lint-rule no_raw_html`
* `--lint-rule one_sentence_per_line`
* `--lint-rule heading_conventions`
* `--lint-rule deprecated_directives`
* `--lint-mode error`

CI's docs builds can then enable the appropriate lint profile, while downstream users get an unopinionated parser by default.

This does feel beyond the scope of this PR, though.
