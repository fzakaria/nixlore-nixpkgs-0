From: "magic0whi" <magic0whi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/bind: add `domains` option for declarative DNS zone generation
Date: Thu, 21 May 2026 18:05:36 +0000
Message-ID: <522745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522745
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Notes

I've found dns.nix and now I'm focusing on merge into them instead

Known bugs:
generated reverse zone names should prefix with its corredponding main zones to prevent conflict

## Introduction

Introduces `services.bind.domains`, a structured interface for configuring BIND zones without authoring raw zone files. Given host-to-address mappings and network prefix definitions, the module auto-generates:

- Forward zones (A and AAAA records per host)
- Subdomain records (A, AAAA, CNAME, and @ apex)
- Reverse zones (in-addr.arpa for IPv4, ip6.arpa for IPv6)
- SOA records with configurable mName, rName, serial, and TTL fields

The per-domain `mutable` flag enables DDNS & DNSSEC: generated zone files are installed to `services.bind.directory` at preStart so named can update or sign them at runtime. `checkConfig` is automatically disabled if any domain has `mutable = true`.

Computed zones are merged into `services.bind.zones`, so the existing interface remains fully usable alongside the new one.

Extends `nixos/tests/bind.nix` with a shared config module and a `run_dns_tests` helper covering dual-stack hosts, single-stack (v4-only and v6-only) hosts, CNAME and apex (@) subdomain records, IPv4 PTR lookups, and IPv6 PTR lookups -- exercised against both immutable and mutable zone generation modes.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522500`
Commit: `45ffbb8c5556c7c54f7e2ac0258ac81fced679e8`

## AI Disclosure

I used Claude Sonnet 4.6 to assist in
- Generating the commit messages

I used Gemini 3.1 Pro to assist in
- Fill option descriptions
- IPv4 reverse logic in function `gen_reverse_v4_records`
- IPv6 reverse logic in function `gen_reverse_v6_records`
- Understand what `defaultText` do
- Idea of `install_scripts` for mutable zones
- Preliminary version of the test unit

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522745
base-commit: 02a7b0a123d62ea134ea47b7c8052387d5e251ea
