From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torch: fix UB causing SIGTRAP on aarch64-darwin MPS
Date: Thu, 12 Feb 2026 15:22:28 +0000
Message-ID: <489817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489817
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Fix undefined behavior in PyTorch's MPS `cat` operation and CPUBlas brgemm that causes SIGTRAP (exit code 133) on aarch64-darwin
- Root cause: `std::vector::reserve()` followed by `operator[]` access beyond `size()`
- nixpkgs' libc++ hardening (`_LIBCPP_HARDENING_MODE_EXTENSIVE`) catches this UB at runtime via `__builtin_trap()`

## Details
`reserve(n)` allocates capacity but keeps `size()` at 0. Accessing `[idx]` where `idx >= size()` is undefined behavior per the C++ standard. With `_LIBCPP_HARDENING_MODE_EXTENSIVE` (enabled in nixpkgs), libc++ adds bounds checking to `operator[]` that calls `__builtin_trap()` on violation, producing `brk #0x1` (SIGTRAP) on aarch64.

Two instances found:

1. **`aten/src/ATen/native/mps/operations/Shape.mm`**: MPS `torch.cat()` — triggers on any `torch.cat` call on MPS device. Fixed upstream by refactoring in pytorch/pytorch#165373 (not yet in 2.9.1).

2. **`aten/src/ATen/native/CPUBlas.cpp`**: OneDNN brgemm microkernel — not triggered on aarch64-darwin but same UB pattern. Still present in upstream main.

Fix: `reserve()` → `resize()` (one-line change per instance).

## Reproduction
```python
import torch
device = torch.device("mps")
t = torch.randn(1, 10, 384, device=device)
m = torch.ones(1, 10, device=device)
with torch.no_grad():
    e = m.unsqueeze(-1).expand(t.size()).to(t.dtype)
    s = torch.sum(t * e, 1)
    sm = e.sum(1).clamp(min=1e-9)
    r = s / sm
    o = torch.cat([r], 1)      # UB occurs here (Shape.mm reserve→operator[])
    torch.mps.synchronize()     # SIGTRAP when GPU executes
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489817
base-commit: da424346a4fa07f9b85c69ee1692403dd36ff773
