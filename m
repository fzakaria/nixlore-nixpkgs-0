From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Wed, 04 Feb 2026 11:39:01 +0000
Message-ID: <486664.c3846937828@nixpkgs.nixlore.dev>
In-Reply-To: <486664@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#issuecomment-3846937828
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rather than putting `nixfmt` everywhere, I opted to teach people to use `treefmt` instead. This is more correct, as we have formatting rules for non-nix files, and also may invoke `nixfmt` with non-default options.

Before looking at the diff: I agree *in principle* with this direction. Encouraging use of nixpkgs' treefmt config rather than naming `nixfmt` directly is generally the right default.

I think it helps to be explicit about *which layer* we're talking about in each place:

- Nixfmt the project
- Nixpkgs' treefmt configuration (what we actually want people to apply)
- The user-facing command (`treefmt` / `nix-shell --run treefmt`)

In documentation and contributor guidance, we should usually be steering people toward "apply the nixpkgs treefmt config", typically via `nix-shell --run treefmt`. In that sense, this change looks directionally correct.

One related (but probably out-of-scope) point: #425551 is also relevant for scripts, where the question becomes *which* nixpkgs instance we source treefmt and nixfmt from (environment, local checkout, or CI-pinned revision with Hydra caches). I don't think this PR needs to resolve that, but it's worth keeping in mind.
