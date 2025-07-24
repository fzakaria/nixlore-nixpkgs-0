From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 15:24:58 +0000
Message-ID: <428076.c3113906530@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3113906530
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear: We only do eval with Nix 2.29 right now. We do parse checks with Nix 2.3, 2.29 and Lix.
> 
> Do I understand correctly, that you're suggesting to just remove Nix 2.3 from that, and only do parse checks with 2.29 and Lix?

Right. I thought we might do some other checks against the minimal version too. I think it would be good to have more thorough checks of eval against what we claim as our baseline – especially, checks that no derivation/output hashes change! – but I assume it would probably have to wait for merge queues.

> Aka: Do we consider Lix to still reflect "2.18", even if it advances?

My understanding is that Lix do not intend to introduce any new language‐accessible functionality without explicit feature gating or versioning – at least out of “obviously unstable” edge cases? – but I can’t speak with confidence there; maybe that only applies to syntax rather than built‐ins? Hopefully someone from the Lix team can comment more authoritatively. But there are definitely things in newer versions of Nix that Lix does not implement and I think does not intend to, so I think it’s sensible as a “keep us honest” choice for 2.18 compatibility.

Note that 24.05 shipped with Nix 2.18 as the default. So I think we do actually care about compatibility with Nix 2.18, and 2.24 would be too much; yeah, 24.05 is long EOL, but I don’t feel good about the idea that we could break even evaluating a new version to upgrade after you take a machine that hasn’t been touched in under a year out of storage. Unfortunately we have no way to validate that directly in CI.
