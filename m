From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quickwit: 0.8.2 -> 0.8.2-unstable-2025-09-23
Date: Sat, 01 Nov 2025 21:44:20 +0000
Message-ID: <457642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457642
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #394720, so CCing @TomaSajt @happysalada 

Upstream has switched to Rust 1.90, which is the current version on staging.
However, It already builds on master with Rust 1.89 and in the current state, all of the tests pass.

`rendezvous_hasher::tests::test_utils_sort_by_rendez_vous_hash`:
no longer fails, as they now account for the change to `Hash` for `IpAddr`.

`rate_limiter::tests::test_rate_limiter_acquire`:
continues to fail, but this test passes in their upstream CI,
so I assume this is simply a flaky test?

EDIT: more tests fail now 😄 
all with 
```console
quickwit> rustls crypto ring default provider installation should not fail: CryptoProvider { cipher_suites: [TLS13_AES_256_GCM_SHA384, TLS13_AES_128_GCM_SHA256, TLS13_CHACHA20_POLY1305_SHA256, TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384, TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256, TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256, TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384, TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256, TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256], kx_groups: [X25519, secp256r1, secp384r1], signature_verification_algorithms: WebPkiSupportedAlgorithms { all: [ .. ], mapping: [ECDSA_NISTP384_SHA384, ECDSA_NISTP256_SHA256, ED25519, RSA_PSS_SHA512, RSA_PSS_SHA384, RSA_PSS_SHA256, RSA_PKCS1_SHA512, RSA_PKCS1_SHA384, RSA_PKCS1_SHA256] }, secure_random: Ring, key_provider: Ring }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/457642
base-commit: 7a1ba44fcc6ed0723795aa1cac5230ff937eebc4
