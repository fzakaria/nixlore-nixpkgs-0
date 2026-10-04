From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] acme-proxy: init at 0.6.0
Date: Sun, 04 Oct 2026 01:34:33 +0000
Message-ID: <570017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570017
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Description

Initial addition of [acme-proxy](https://github.com/acme-proxy/acme-proxy), an ACME (RFC 8555) server in Rust. Single binary that handles both the ACME server (`serve`) and admin CLI (`account`, `order`, `audit`, `eab`, `upstream`, …). Three issuance backends: embedded local CA, relay to an upstream ACME CA, or delegation to a script. Configurable policy engine (IP allowlists, FCrDNS, identifier allow/deny, EAB, optional NetBox/phpIPAM IPAM lookup, custom script hooks). Features TOTP-protected web admin UI, Prometheus metrics endpoint, durable job queue, structured logging, and ACME Renewal Information (RFC 9773).

Version 0.5.0 was the current release as of adding. The crate is pre-1.0 and the upstream README explicitly states that the database schema is the only compatibility guarantee (`crates/store/migrations/` is append-only).

The `hsm` Cargo feature (PKCS#11 token support via `cryptoki`) is not enabled in this package, since `pkgs/by-name/cr/cryptoki` is not yet in nixpkgs. Operators who need it can build with `acme-proxy.override { buildFeatures = [ "hsm" ]; }` once that lands.

##### Checklist

- [x] Built on platform(s): `x86_64-linux` (sandboxed)
- [x] Tested compilation of all pkgs that depend on this change: N/A (no dependents)
- [ ] Tested via one or more NixOS test(s) if existing and applicable: N/A (no existing tests)
- [x] nixpkgs-review

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570017
base-commit: d8f558516b1b058ec40ca36397766d7a84780028
