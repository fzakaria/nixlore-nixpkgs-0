From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Sun, 05 Jul 2026 13:20:39 +0000
Message-ID: <538502.c4886183804@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4886183804
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So iiuc, GFM admonition _parsing_ support is added unconditionally. The flag only controls output.

Correct. The parsing side coerces MarkdownIt tokens into admonition tokens; both styles get coerced unconditionally.

> > This also gives NixOS and Nixpkgs the option of adopting GFM alert syntax in the future if desired. Whether that policy should change is intentionally out-of-scope for this PR.
> 
> In practice this PR means that we stop "enforcing" the current standard and GFM usage will creep in. I'm ok with that, because I support this change.

Agreed, but I wanted to separate an actual policy change from the underlying implementation's support.

For comparison, we don't have any tooling restrictions on line-wrapping styles, but we _do_ still have a [one-sentence-per-line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) policy.

Relaxing the admonition-style policy would need to happen separately [here](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#admonitions); I've avoided doing that to keep this PR focused on implementation and out-of-tree usage. After this PR lands, I'd happily endorse a PR updating the Nixpkgs admonition policy/docs.

> The point of using markdown is that it's supposedly easy. Let's make it so.

🚀
