From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv: linux: simplify bootstrap by inheriting per-stage packages
Date: Sun, 24 May 2026 07:16:59 +0000
Message-ID: <519965.c4527695563@nixpkgs.nixlore.dev>
In-Reply-To: <519965@nixpkgs.nixlore.dev>
References: <519965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519965#issuecomment-4527695563
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval-time inputs to each final-stdenv package are identical to staging — same compiler version, same configureFlags, same NIX_CFLAGS_COMPILE, same hardening flags. Only intermediate-stage derivation hashes change.

So if I understood correctly:
If we consider the final stdenv, it has some input derivations. Those input derivations are built to produce some outputs. These outputs have bit-for-bit identical content, as compared to prior to this PR. But the input derivation expressions are different. Is this correct?
