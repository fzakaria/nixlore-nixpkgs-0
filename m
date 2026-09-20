From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nspawn: pass extraFlags through the argv array
Date: Sun, 20 Sep 2026 16:49:01 +0000
Message-ID: <565286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565286
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`containers.<name>.extraFlags` are concatenated into `EXTRA_NSPAWN_FLAGS` and expanded unquoted (`SC2086`). A flag whose value contains spaces is split across argv.
```nix
extraFlags = [ "--system-call-filter=~@obsolete @debug" ];
```
becomes `--system-call-filter=~@obsolete` plus `@debug`. systemd-nspawn then execs `@debug` as PID 1.

## Change

Append `extraFlags` to the existing bash array with `escapeShellArgs`, the same path as `extraVeths`. Leave `EXTRA_NSPAWN_FLAGS` for bind mounts only.

## Things done

- [ ] Tested using sandboxing (`nix-build`, `_NIXOS_TEST_SANDBOX=1`, or similar)
- [ ] Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via NixOS tests (`nixos/tests/containers-*.nix` if applicable)
- [ ] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) (commit message + `Assisted-by` trailer)

I did not run NixOS VM tests. The change is argv-passing in the container start script; `nix-instantiate --parse` succeeded and `nixfmt` reported no diff.

## AI disclosure

Drafted with OpenCode using Grok 4.6. Patch reviewed against `nixos-containers.nix` (existing `extraFlags` bash array / `escapeShellArgs` for extraVeths, unquoted `EXTRA_NSPAWN_FLAGS`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565286
base-commit: 8cb8f896983571463db567ccfe6c98925afef48d
