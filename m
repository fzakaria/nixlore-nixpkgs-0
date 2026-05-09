From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-zulip-bridge: relax mautrix upper bound
Date: Sat, 09 May 2026 22:01:45 +0000
Message-ID: <518512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518512
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`matrix-zulip-bridge` was failing to build on Hydra because its
`pyproject.toml` pins `mautrix>=0.20,<0.21`, while nixpkgs currently
ships `mautrix 0.21.0`. The `pythonRuntimeDepsCheckHook` correctly
rejected the wheel:
```
Checking runtime dependencies for matrixzulipbridge-0.4.1-py3-none-any.whl
  - mautrix<0.21,>=0.20 not satisfied by version 0.21.0
```
The upper bound is conservative pinning rather than a real
incompatibility — the package works fine against `mautrix 0.21`. This
PR relaxes the constraint via `pythonRelaxDeps`, which is the
idiomatic nixpkgs approach for this class of failure.

## Things done

- Built the package locally on `aarch64-linux`:
  - `nix-build -A matrix-zulip-bridge` → success
  - `pythonImportsCheckPhase` passes (`matrixzulipbridge` imports cleanly)
- Ran `nixpkgs-review wip`:

  ```
  3 packages built:
  matrix-zulip-bridge  matrix-zulip-bridge.dist  tests.config-nix-unit
  ```
- [x] Built on platform(s):
  - [x] `aarch64-linux`
  - [ ] `x86_64-linux`
  - [ ] `aarch64-darwin`
  - [ ] `x86_64-darwin`
- [x] For packages that are added or have its source/version changed:
  - [x] Tested that the resulting package builds and runs as expected
- [ ] Tested via one or more NixOS test(s) if existing tests were not
  sufficient to cover the change, and added new ones if necessary:
  - N/A — runtime metadata fix only, no behavioural change.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`):
  - [x] `matrix-zulip-bridge --help` runs.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## ZHF

ZHF: #516381

Hydra failure: https://hydra.nixos.org/build/326832010

This is a contribution to the Zero Hydra Failures campaign — a build
failure caused by an over-tight runtime dependency upper bound, fixed
without bumping any other package or rebuilding the world.

Please add the `0.kind: ZHF Fixes` label.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518512
base-commit: 7482cd1454eb629b379cc4d8e363d1d72f5b7594
