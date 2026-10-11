From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-video-*: disable bindnow hardening
Date: Sun, 11 Oct 2026 16:06:33 +0000
Message-ID: <545344.r5483973743@nixpkgs.nixlore.dev>
In-Reply-To: <545344@nixpkgs.nixlore.dev>
References: <545344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545344#pullrequestreview-5483973743
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified the change like described in the PR description.

Thank you for digging into this. The problem was quickly discovered for the amdgpu driver because people seem to actually use that one. So thank you again for fixing all the other drivers aswell.

Before I moved all the xorg package set packages to pkgs/by-name, the whole package set had a blanket `hardeningDisable = [ "bindnow" "relrow" ]`.
Bindnow was originally disabled in f519a255a56e7c42d04d1beb666d685078cc7e18, which reads:
> xorg: switch off bindnow hardening for all packages
> X otherwise fails to load modules.

This also checks out with your explanation of the problem.

Reviewed-by: quantenzitrone <quantenzitrone@users.noreply.github.com>
