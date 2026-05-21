From: "magic0whi" <magic0whi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/bind: add `domains` option for declarative DNS zone generation
Date: Thu, 21 May 2026 06:51:34 +0000
Message-ID: <522500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522500
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces `services.bind.domains`, a structured interface for configuring BIND zones without authoring raw zone files. Given host-to-address mappings and network prefix definitions, the module auto-generates:

- Forward zones (A and AAAA records per host)
- Subdomain records (A, AAAA, CNAME, and @ apex)
- Reverse zones (in-addr.arpa for IPv4, ip6.arpa for IPv6)
- SOA records with configurable mName, rName, serial, and TTL fields

The per-domain `mutable` flag enables DDNS & DNSSEC: generated zone files are installed to `services.bind.directory` at preStart so named can update or sign them at runtime. `checkConfig` is automatically disabled if any domain has `mutable = true`.

Computed zones are merged into `services.bind.zones`, so the existing interface remains fully usable alongside the new one.

Extends `nixos/tests/bind.nix` with a shared config module and a `run_dns_tests` helper covering dual-stack hosts, single-stack (v4-only and v6-only) hosts, CNAME and apex (@) subdomain records, IPv4 PTR lookups, and IPv6 PTR lookups -- exercised against both immutable and mutable zone generation modes.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/522500
base-commit: e69db3665ff5924b164565451d7fb4977eb09a0d
