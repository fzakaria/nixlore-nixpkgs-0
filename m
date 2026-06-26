From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Fri, 26 Jun 2026 15:59:08 +0000
Message-ID: <533439.r4580862612@nixpkgs.nixlore.dev>
In-Reply-To: <533439@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#pullrequestreview-4580862612
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Tests in nspawn containers boot faster, bring a less chatty startup, on top of not requiring fixed pre-allocation of RAM, which seems to have become pricier these days.
I believe there is value in having those benefits available when testing deployments as well.

Footguns aren't introduced for fun, but because some people derived value at some point.
Most weird things in software are documented somewhere and from my experience on working with legacy systems, people don't make judgement calls, but are still being bitten at the worst possible time.

Like, we do want to write tests and veriyf that activation is OK and now there's a secret hidden flag that's like "yeah it's fine, but these three things are silently broken". How many modules hardcode the existence of a /run/wrappers/bin again?

To me, the correct way would be to enable suid-less systems, have NixOS yell loudly if something is trying to use /run/wrappers/bin (right now that's a string) and then you can enable switching for non-suid systems inside the sandbox.

But massaging the testing subsystem to have a poorly defined subset of NixOS being switchable sounds like a bad idea to me.
