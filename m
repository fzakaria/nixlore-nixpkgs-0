From: "schickling" <schickling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: tests fail on aarch64-linux under binfmt/QEMU emulation
Date: Thu, 01 Jan 2026 16:57:48 +0000
Message-ID: <475953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475953
X-GitHub-Login: schickling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

When building `fish` for `aarch64-linux` using binfmt/QEMU emulation on an x86_64 host (common pattern for Raspberry Pi deployments), two tests consistently fail:

- `tests/checks/noshebang.fish`
- `tests/pexpects/torn_escapes.py`

These are timing-sensitive tests that work on native aarch64 but fail under QEMU emulation.

## Build log excerpt

```
187 / 189 passed (39 skipped)
Failed tests:
    tests/checks/noshebang.fish
    tests/pexpects/torn_escapes.py
FAILED: [code=1] CMakeFiles/fish_run_tests
```

## Environment

- Host: x86_64-linux with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]`
- Target: aarch64-linux (Raspberry Pi 4)
- Fish version: 4.3.2
- nixpkgs: master (commit 821647d8479ce41cafa8294de5abc081e87151e2)

## Expected behavior

Fish should build successfully for aarch64-linux when using remote builders with binfmt emulation, similar to how Darwin already has `doCheck = !stdenv.hostPlatform.isDarwin`.

## Suggested fix

Either:
1. Disable these specific flaky tests on aarch64-linux
2. Add detection for binfmt/QEMU emulation and skip timing-sensitive tests
3. Disable `doCheck` for aarch64-linux entirely (like Darwin)

## Workaround

Using an overlay to disable tests:
```nix
fish = prev.fish.overrideAttrs (old: { doCheck = false; });
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475953
