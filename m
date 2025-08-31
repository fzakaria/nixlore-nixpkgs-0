From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] curl: enable HTTP/3 support by default
Date: Sun, 31 Aug 2025 08:40:41 +0000
Message-ID: <435914.c3239920685@nixpkgs.nixlore.dev>
In-Reply-To: <435914@nixpkgs.nixlore.dev>
References: <435914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435914#issuecomment-3239920685
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ngtcp2 package supports OpenSSL 3.5 only through the `libngtcp2_crypto_ossl` helper library. I don't think this is full support.

According to both [the documentation](https://github.com/ngtcp2/ngtcp2?tab=readme-ov-file#crypto-helper-library) and what I have observed during builds, ngtcp2 uses a helper library for *all* cryptography libraries. It is true that quictls uses a different one (aptly called `libngtcp2_crypto_quictls`) and that the OpenSSL one has some extra requirements on its use that are documented there. However the only consumer of the quictls-using ngtcp2 in nixpkgs is curl, which [documents](https://curl.se/docs/http3.html#build-with-openssl) building ngtcp2 against OpenSSL upstream without extra warnings, so I assume it is fine.

> I would prefer to use quictls in curl by default, but no one will agree to that - #179579

For reasons that have only become better since then. The released quictls is [unmaintained](https://github.com/quictls/openssl) and had its last release 11 months ago, and OpenSSL in the meantime had several security-relevant changes such as [vulnerability fixes](https://openssl-library.org/news/vulnerabilities/index.html) and the introduction of ML-KEM support in 3.5 (for hybrid post-quantum key exchange support). Meanwhile the [supposed replacement](https://github.com/quictls/quictls) has no release at all yet, and with upstream OpenSSL improving their QUIC support the case for QuicTLS does not look to get more compelling.
