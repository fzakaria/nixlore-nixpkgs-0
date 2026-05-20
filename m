From: "abstracts33d" <abstracts33d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jcs-canonicalize: init at 0.2.1
Date: Wed, 20 May 2026 12:07:06 +0000
Message-ID: <522216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522216
X-GitHub-Login: abstracts33d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC 8785 JSON canonicalizer (JCS) with a SHA-256-over-canonical-bytes helper. CLI plus Rust library.

Produces deterministic byte sequences for cryptographic signing of JSON artifacts: signed audit trails, JWS detached signatures, supply-chain attestations (sigstore / in-toto adjacent), content-addressed JSON stores, and cross-language signature workflows.

- Upstream: https://github.com/arcanesys/jcs-canonicalize
- crates.io: https://crates.io/crates/jcs-canonicalize
- RFC 8785: https://datatracker.ietf.org/doc/html/rfc8785

This package is a thin CLI on top of the [`serde_jcs`](https://crates.io/crates/serde_jcs) library (the most-downloaded RFC 8785 implementation on crates.io; already a transitive dependency in nixpkgs). The upstream test suite asserts byte-identity against the [cyberphone/json-canonicalization](https://github.com/cyberphone/json-canonicalization) reference corpus — the de facto cross-implementation conformance benchmark used by the Go, Java, JavaScript, Python, and .NET reference implementations — plus targeted edge cases for non-BMP UTF-16 key sort, ECMAScript `Number.toString` boundaries, C0-control escaping, and NaN/Infinity rejection. Release tags are GPG-signed. Upstream CI runs `cargo fmt --check`, `cargo clippy -D warnings`, and `cargo test --locked` on every push, PR, and release tag.

### Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] [`./ci/nixpkgs-vet.sh master`](https://github.com/NixOS/nixpkgs-vet) passes (`Validated successfully`).
- [x] `nix fmt` reports no changes.
- [x] `nix-build -A jcs-canonicalize` succeeds.
- [x] `passthru.tests.basic` succeeds (`nix-build -A jcs-canonicalize.tests.basic`).
- [x] Smoke test of the installed binary:
  ```
  $ echo '{"b":2,"a":1}' | ./result/bin/jcs-canonicalize
  {"a":1,"b":2}
  $ echo '{"x":[3,1,2],"a":{"z":1,"a":2}}' | ./result/bin/jcs-canonicalize
  {"a":{"a":2,"z":1},"x":[3,1,2]}
  ```
- [x] Maintainer addition is in a separate commit (`maintainers: add abstracts33d`) ahead of the package commit (`jcs-canonicalize: init at 0.2.1`), per `CONTRIBUTING.md`.
- [x] Fits CONTRIBUTING.md.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522216
base-commit: dd4831e3f725c9511834428a09b554f019a19855
