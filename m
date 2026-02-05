From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] update netbird server modules
Date: Thu, 05 Feb 2026 18:03:56 +0000
Message-ID: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

The existing NetBird server modules have limited configurability - management and signal lack TLS options, there's no relay server module, and the embedded IDP isn't exposed. Essentially, the NixOS module's options lag pretty far behind the latest versions of NetBird's various components

## Changes

Bug fix: signal state directory

The signal server's RuntimeDirectory, StateDirectory, and WorkingDirectory all pointed to netbird-mgmt instead of netbird-signal. This caused signal and management to share (and potentially corrupt) each other's files when both ran on the same machine.

New module: services.netbird.server.relay

Full relay server module with:
- Typed port option (default 33080) for the internal listen port - avoids conflicts with nginx on port 443
- Secure secret injection via systemd LoadCredential → EnvironmentFile → NB_AUTH_SECRET env var (secret never appears in /proc or the Nix store)
- Embedded STUN server with configurable UDP ports
- Nginx reverse proxy with WebSocket upgrade headers
- Firewall integration (openFirewall)
- extraOptions escape hatch for advanced CLI flags (direct TLS, etc.)
- DynamicUser = true and full systemd hardening (ProtectSystem = "strict", etc.)

The orchestrator module (server.nix) gains useRelay and relayAuthSecretFile options to wire relay + management together automatically.

Expanded: services.netbird.server.management

- Relay integration: relayAddresses and relaySecretFile (via _secret pattern for JSON config injection)
- Database backends: store.engine (sqlite/postgres/mysql) with store.postgres.dsnFile / store.mysql.dsnFile for secret DSN handling
- Embedded IDP: idp.embedded.enable toggle - sets ManagerType = "integrated" and provides sensible ProviderConfig defaults derived from domain. Users customize via the freeform settings option (e.g.
settings.ProviderConfig.Owner.Email)
- TLS support (Let's Encrypt or manual certs)
- GeoLite updates disabled by default (privacy for self-hosted)
- Backwards-compat aliases: singleAccountModeDomain → singleAccountMode.domain, disableSingleAccountMode → removed with migration message
- ProtectSystem = "strict" and full systemd hardening

Expanded: services.netbird.server.signal

- TLS support (Let's Encrypt or manual certs) with validation assertions
- Firewall integration (openFirewall)
- Metrics port option
- ProtectSystem = "strict", restartTriggers, directory mode hardening

Expanded: services.netbird.clients (client module)

- Multi-instance support via services.netbird.clients.<name>
- DNS, routing, and firewall configuration options
- Rosenpass (post-quantum cryptography) support
- SSH server integration
- Self-hosted server connection options

**Commits**

1. nixos/netbird: expand client module options - multi-instance client support, DNS/routing/firewall options, Rosenpass, SSH server, self-hosted connection; expanded netbird.md documentation; register new heading
IDs in redirects.json
2. nixos/netbird: fix signal server state directory - 3-line bug fix: netbird-mgmt → netbird-signal in RuntimeDirectory/StateDirectory/WorkingDirectory
3. maintainers: add shuuri-labs - add maintainer entry to maintainer-list.nix
4. nixos/netbird: update server maintainer to shuuri-labs - change meta.maintainers in server.nix
5. nixos/netbird: add TLS and firewall options to signal server - TLS (Let's Encrypt / manual certs), openFirewall, metricsPort, assertions, ProtectSystem = "strict", restartTriggers
6. nixos/netbird: add relay server module - new relay.nix with secure secret handling (LoadCredential + EnvironmentFile), STUN, nginx, firewall, DynamicUser = true; server.nix gains useRelay/relayAuthSecretFile
orchestration and unconditional turnDomain default
7. nixos/netbird: expand management server options - relay config, database backends, embedded IDP, TLS, backwards-compat aliases, ProtectSystem = "strict", Relay.Secret warning fix, defaultText corrections
8. nixos/tests/netbird: reorganize and add server tests - move client test into directory, add server-management (3 nodes), server-signal, server-relay tests
9. nixos/netbird: update server documentation - expanded server.md with quickstart, relay vs Coturn, embedded IDP, database, and complete examples

**Tests**
- Reorganized nixos/tests/netbird.nix → nixos/tests/netbird/ directory with client.nix, server-management.nix, server-signal.nix, server-relay.nix
- Management test covers 3 configurations: basic, with relay, with PostgreSQL
- Signal test verifies service startup, correct ports, and isolated state directory
- Relay test verifies service startup, port binding, state directory, and firewall rules

**Documentation**
- Expanded netbird.md (client) with DNS, routing, security, Rosenpass, SSH, and self-hosted sections
- Expanded server.md with quickstart guides (Coturn and relay), relay vs Coturn comparison table, embedded IDP setup, PostgreSQL backend example, relay standalone configuration, and a complete self-hosted example

## How to test
```bash
# Run all NetBird tests
nix build .#checks.x86_64-linux.nixosTests.netbird -L

# Run individual tests
nix build .#checks.x86_64-linux.nixosTests.netbird.server-management -L
nix build .#checks.x86_64-linux.nixosTests.netbird.server-relay -L
nix build .#checks.x86_64-linux.nixosTests.netbird.server-signal -L
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487367
base-commit: 7dd586fcb88a5cc9a278b82d4b490670796603d8
