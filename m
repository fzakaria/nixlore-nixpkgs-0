From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] nixos/kopia: init module
Date: Fri, 27 Feb 2026 16:46:15 +0000
Message-ID: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed [this](https://github.com/NixOS/nixpkgs/issues/163024).

## Module implementation

### Systemd Services

Each backup config creates a chain of systemd services:
```
repository (oneshot, RemainAfterExit) ──► policy (oneshot, optional, wantedBy snapshot sevrice)
    │                                          │
    │                                          ▼
    └──► web server (simple, optional)    snapshot (oneshot)
                                               ▲
                                          timer (optional)
```
- **repository**: connects/creates the repo on start, disconnects on stop
- **policy**: sets retention & compression via `kopia policy set`
- **snapshot**: runs `kopia snapshot create` with optional pre/post hooks and resource controls (nice, IO scheduling)
- **timer**: standard systemd timer (`OnCalendar`, `Persistent`, `RandomizedDelaySec`)
- **web**: long-running `kopia server start` with basic auth and optional TLS

All services get hardening: `ProtectSystem=strict`, `PrivateTmp`, `NoNewPrivileges`.

### Some decisions about this module

#### Systemd timer over kopia server scheduling

Kopia server has built-in snapshot scheduling, but we use systemd timers instead because:
- Repository connection(or setup) is owned by a systemd service (`RemainAfterExit=true`). Having kopia server also manage scheduling would create inconsistency over who owns the repo lifecycle.
- Systemd timers fit naturally into the service dependency chain.

#### Repository setup

Two ways to set up a repository:
1. **Write `repository.config` directly**:
    1. complex internal format, encrypted creds...
    2. may break across versions
2. **Use `kopia repository connect/create` CLI** (chosen):
    1. maps to documented CLI, kopia handles config generation and validation.
    2. we would loose some flexibility about some backend types(Azure blob, GCS...), because we can't test it properly.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/494870
base-commit: 43d76fe0957966c5c0c72514640006214bfb06fe
