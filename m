From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Wed, 01 Oct 2025 10:30:38 +0000
Message-ID: <435082.c3355706456@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3355706456
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and, one more time, we have no tool that can "prove the closure is free", unless we simply never import nixpkgs with `allowUnfree`

Thank you for clarifying that once more - I had not understood the full consequences of this change before.

With this change:
- Unfree packages are available as variants, without a config option blocking them.
- Since we don't prevent use of variants in Nixpkgs, yet, we must very much expect that somebody merges a reference to `pkgsUnfree` into nixpkgs.
- Once there is a reference, hydra will build this unfree package.
- Once hydra builds it, this package will be distributed by the binary cache.

This means that this change is **entirely unacceptable, because it risks us distributing packages, that we are not allowed to.**

This is a definitive, legal blocker, without any room for negotiation, I'm afraid. For this reason, I am closing this PR.
