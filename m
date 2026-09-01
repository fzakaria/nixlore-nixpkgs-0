From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault-agent: make the start limit overridable
Date: Tue, 01 Sep 2026 10:39:00 +0000
Message-ID: <557337.c5492685198@nixpkgs.nixlore.dev>
In-Reply-To: <557337@nixpkgs.nixlore.dev>
References: <557337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557337#issuecomment-5492685198
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed by reading `nixos/modules/services/security/vault-agent.nix`; not built, since this is a priority change with no build surface.

The change is correct and does what it says. Without `mkDefault` these two are at normal priority, so a user definition doesn't override them — it collides, and the only way out is `mkForce`. `mkDefault` makes them behave the way most people expect module defaults to behave.

question (non-blocking): the same applies to their neighbours in the same block, and I wondered whether leaving them out was deliberate:

```nix
TimeoutStopSec  = "30s";
Restart         = "on-failure";
```

Both are hardcoded at normal priority, and both are things an operator plausibly wants to change — arguably more often than the start limit.

~~It's also worth noting this module generates units for two flavours (`consul-template` and `vault-agent`) from the same code, so someone running both currently can't give them different restart policies without `mkForce`.~~

[edit: struck the sentence above — it's wrong. The two flavours produce separate units via `mapAttrs'`, so their `serviceConfig` values are independent option paths; sharing the generator doesn't couple them.]

Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). I read the module myself and the reasoning above is mine.
