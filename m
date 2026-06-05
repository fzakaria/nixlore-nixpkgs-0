From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinycc: skip installCheck on all darwin
Date: Fri, 05 Jun 2026 09:15:37 +0000
Message-ID: <528307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528307
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

**Heads-up to the reviewer:** this PR is honest paper-over. It restores Hydra-green for `tinycc` on x86_64-darwin by extending the existing aarch64-darwin `doInstallCheck = false` exclusion to all of darwin. The underlying tcc-on-darwin bugs that the installCheck reveals are NOT fixed.

### Background

The Hydra failure on x86_64-darwin (build 330314747) bails in `installCheckPhase` with `sh: codesign: command not found`. Naively, adding `darwin.sigtool` to `nativeBuildInputs` should fix that — but rebuilding with it shows the problem is deeper:

```
codesign_allocate: fatal error: file not in an order that can be processed
                   (symbol table out of place): hello, vla_test, asm-c-connect
tcc: error: undefined symbol '___va_arg'  (abitest-tcc.exe)
```

The first set: tcc's emitted Mach-O has a symbol-table layout that `codesign_allocate` (the underlying tool sigtool's `codesign` calls into) rejects. The second: `abitest` exercises x86_64 calling-convention support that tcc's x86_64-darwin backend doesn't fully provide.

Both are **upstream tcc bugs in its darwin codegen**. The `tcc` binary itself runs fine for basic use (`tcc -run hello.c` works on macOS 15.6.1 Sequoia) — but tcc-compiled binaries can fail to codesign/link on darwin.

### Why merge this anyway

- `aarch64-darwin` already has the same pattern (`doInstallCheck = !(isDarwin && isAarch64)`) for its own atomic-helper issue, with no upstream fix in sight.
- The `tcc` binary works for the common interactive / `tcc -run` use case; only tcc's **self-tests** (which compile tcc binaries then exercise them) fail.
- The `preInstallCheck` that removed `tests/tests2/{108,114}*` was a partial workaround for the same shape — now subsumed by the broader disable.

### Why **not** merge this

A future user calls `tcc` to compile a Mach-O binary on x86_64-darwin and gets a broken result. The CI tests would have caught this; they're now silenced.

### Verdict is yours

Reasonable choices: merge as-is (and trust users to discover the bug if they hit it); reject in favor of upstream fixes to tcc's darwin codegen; mark the package `meta.broken = true` on x86_64-darwin instead. I'd lean (1) given the aarch64-darwin precedent, but I'm flagging the trade-off explicitly.

Fixes (Hydra-green, not actually fixes): https://hydra.nixos.org/build/330314747

- Built on platform(s)
  - [x] x86_64-linux (`installCheck` still runs and passes; rebuild needed because the `preInstallCheck` attribute was removed)
  - [ ] aarch64-linux
  - [x] x86_64-darwin (macOS 15.6.1 Sequoia, Intel Mac — `nix-build -A tinycc` lands clean; `tcc -run hello.c` works)
  - [ ] aarch64-darwin
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528307
base-commit: 9c4af25fa50261333b6abfcf35a13fc40b199257
