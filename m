From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: retry a failed order instead of waiting for the daily timer
Date: Sun, 23 Aug 2026 15:52:55 +0000
Message-ID: <555001.c5386899254@nixpkgs.nixlore.dev>
In-Reply-To: <555001@nixpkgs.nixlore.dev>
References: <555001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555001#issuecomment-5386899254
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to be conservative in how often we attempt to request a certificate, especially by default.
In many cases a failure to request a tls cert is might be unlikely to succeed in the near future, for example if a DNS entry wasnt added(so it never succeeds) or only after the first attempt(might only succeed with a significant delay due to resolvers likely caching a NXDOMAIN with a large TTL of multiple hours).

This might lead to more problems, because it might trigger a certificates authorities rate limits (i.E. [let's encrypt](https://letsencrypt.org/docs/rate-limits/)) if each restart results in a failed request to the CA, especially in cases of multiple Domains/Hosts.
It might be better to manually retrigger a service or add  a module to set RESTART to your own config if that functionality is important to you
