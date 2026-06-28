From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module System: making class more prevalent in submodule definitions
Date: Sun, 28 Jun 2026 13:50:09 +0000
Message-ID: <536086.c4826296637@nixpkgs.nixlore.dev>
In-Reply-To: <536086@nixpkgs.nixlore.dev>
References: <536086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536086#issuecomment-4826296637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor, and it'd be wise to settle some details before we do more of this, so thank you for starting this conversation.

> * provide a rule to ensure uniqueness, e.g. prefixed with reversed domain notation, e.g. `org.nixos`, `parts.flake`, …

This seems like a good idea, but we don't have migration features yet, for classes that already exist.
1. accepting multiple classes as equivalent, e.g. specify a *list of* classes at `evalModules` and `submoduleWith`
2. emitting migration warnings, though I'm reluctant because of cost/benefit

1 would also benefit the lassulus-proposed integration of wrappers and modular services as "package modules", necessitating a class change, although modular services is at a scale where we could just get away with a treewide class change. Nonetheless, it's evidence that this kind of migration is relevant and worth implementing module system functionality for.
