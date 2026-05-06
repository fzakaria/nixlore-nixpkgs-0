From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Wed, 06 May 2026 05:48:49 +0000
Message-ID: <512623.c4385459144@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4385459144
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the pomerium nixos test failure is unrelated. From the vm test output I posted above, `'pomerium.extensions.ssh.downstream_source_address' does not have an object factory` while envoy is applying pomerium's http-ingress listener. Starting with [pomerium v0.32.0](https://github.com/pomerium/pomerium/releases/tag/v0.32.0), pomerium's HTTP listener config unconditionally configures `envoy.filters.http.set_filter_state` with three `pomerium.extensions.ssh.*` keys. The factories for those keys are registered only in [`pomerium/envoy-custom`](https://github.com/pomerium/envoy-custom) — pomerium's own envoy build, which takes the same upstream envoy source we use and links extra extensions on top of it. I would say fixing pomerium is outside the scope of this PR.
