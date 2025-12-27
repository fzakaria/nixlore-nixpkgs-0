From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: headscale (minor but breaking change on 25.11)
Date: Sat, 27 Dec 2025 14:08:41 +0000
Message-ID: <470399.c3694000512@nixpkgs.nixlore.dev>
In-Reply-To: <470399@nixpkgs.nixlore.dev>
References: <470399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470399#issuecomment-3694000512
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change in Headscale was done in https://github.com/juanfont/headscale/pull/2438, which was released in version v0.26.0 (https://github.com/juanfont/headscale/releases/tag/v0.26.0).

Given that the NixOS module has access to all user-provided settings in `services.headscale.settings` (using a custom config file is not even supported) and can also check against the package version via `services.headscale.package` (although I don't think backwards compatibility is required); this should be easy enough to validate.

We should also expose `dns.override_local_dns` to not rely on Headscale's default setting; and provide a sane default for `dns.nameservers.global` (unless we default `dns.override_local_dns` to `false`).

I might take a stab at a PR later.

**TL; DR**: don't document it, make it work by default.
