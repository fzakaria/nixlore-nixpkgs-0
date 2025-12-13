From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 18:41:08 +0000
Message-ID: <464475.c3649698249@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649698249
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not an authority on this, but I assume we don't consider the `SSL_CERT_FILE` attr to be public API, so moving it into `env` shouldn't break any public API.

Ah, yes! That's a good point.

> `env.SSL_CERT_FILE = finalAttrs.SSL_CERT_FILE;`

IIRC, `stdenv.mkDerivation` checks for repeated attributes it takes directly versus those via `env`. This will most likely fail the evaluation.

> I don't understand why to split this. #470504 seems like the correct fix to me, so we should just do that everywhere?

Having a unified interface for future backports seems to be more important than preserving all local workarounds, especially since we don't guarentee such workarounds to be stable.
