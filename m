From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Tue, 09 Sep 2025 19:17:33 +0000
Message-ID: <438765.c3271980474@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3271980474
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I did a little dance of "roll back nixpkgs in flake.lock to a version for which cache.nixos.org still has a pre-built tailscale, apply kernel patch, nixos-rebuild and reboot into patched kernel, roll nixpkgs forward again", which I think would also have worked if I depended on tailscale for that machine.

Ah right, the tests are only run locally when there is no pre-built package, so switching to a future nixpkgs version on an affected system should work again once hydra is using a newer, patched kernel. In that case it is probably best to just wait for anyone who does not mind being stuck on their current configuration for a while, and otherwise either disable the tests or apply the kernel patch by temporarily disabling tailscale or switching to an older nixpkgs as you did.
