From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Thu, 25 Jun 2026 11:17:40 +0000
Message-ID: <533439.c4798646238@nixpkgs.nixlore.dev>
In-Reply-To: <533439@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#issuecomment-4798646238
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27:

> suppressing errors

Thanks, I've made these paths produce warnings now - on top of gating it for tests (using nspawn) only.

> Can you please expand on why we would want that in the first place, please?

Tests in nspawn containers boot faster, bring a less chatty startup, on top of not requiring fixed pre-allocation of RAM, which seems to have become pricier these days.
I believe there is value in having those benefits available when testing deployments as well.

> I'd actually prefer the additional time from VMs over subtly broken test-environments that don't even match what you'd have in any real-world scenario tbh.

I've documented this trade-off now, such that people would be better empowered to judge it for their own use-case.

Would you rather see it as opt-in behavior, while retaining the current `switch-to-configuration` failure in nspawn tests, to ensure we keep breakage explicit?
