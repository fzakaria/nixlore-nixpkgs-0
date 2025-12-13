From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 17:52:09 +0000
Message-ID: <464475.c3649663852@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649663852
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my loose ends.

Packages with `__structuredAttrs = true` specifies environment variables from attributes via the `env` attribute. However, this is an incompatible change to the `<pkg>.overrideAttrs` interface.

AFAIK, we don't view `<pkg>.overrideAttrs` incompatibility as a "breaking/backward-incompatible change" in general. Still, `<pkg>.overrideAttrs` has been the only way to override `fetchurl`-constructed FODs long before these series of PR trying to fix and stabilize `fetchurl`'s `<pkg>.overrideAttrs`.

How about we merge and backport @MattSturgeon's workaround (PR #470503) when backporting this PR, while leaving the `env` PR #470504 on the master branch?
