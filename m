From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/tests/pdns-recursor: cover forwarding, DNSSEC, and ACL options
Date: Tue, 25 Aug 2026 17:31:03 +0000
Message-ID: <556464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556464
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Follow-up to #556253. That PR added `services.pdns-recursor.api.enable` and a small API/metrics subtest; this one broadens the integration test to cover the recursor options that were previously untested.

The test grows from a single node to a small topology (an authoritative `bind` backend, two recursors, and a client) and adds subtests for:

- **`forwardZones` / `forwardZonesRecurse`** — resolved through the authoritative backend.
- **`dns.allowFrom` / `api.allowFrom`** — both the allow path and the drop path (pdns-recursor drops requests from sources outside the allow list rather than answering).
- **`dnssecValidation`** — validating a DNSSEC-signed island-of-trust zone (asserting the `ad` flag) versus validation disabled. The zone is signed at build time with freshly generated keys and its DS is emitted alongside, so the trust anchor always matches — no import-from-derivation.
- **`serveRFC1918`** — authoritative `NXDOMAIN` for the private reverse zones versus `SERVFAIL` when disabled.
- **`luaConfig`** (`addTA`/`addNTA`) and **`settings`** overriding a module option default.

> [!NOTE]
> This is stacked on #556253 (it needs `api.enable`), so it currently shows that commit too. Once #556253 lands I'll rebase and only the test commit will remain.

## Things done

- Ran `nix-build -A nixosTests.pdns-recursor` — all 13 subtests pass.
- Formatted with `nixfmt-rfc-style`.
- Built on the platform(s):
  - [x] x86_64-linux

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556464
base-commit: bd3135ffc8facb4a105dda4fdd507bba14359928
