From: "stubbedev" <stubbedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: llvmpipe/lavapipe miscompiles on AVX-512 (Zen 4/5) with LLVM 21, fixed in LLVM 22
Date: Fri, 30 Oct 2026 18:09:28 +0000
Message-ID: <581063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581063
X-GitHub-Login: stubbedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (nixos-unstable, 02c087f3fe673c9e317f206a627cb6b910336dbe; master still has `llvmPackages = llvmPackages_21`)

### Describe the bug

llvmpipe (and so lavapipe) JIT-compiles shaders with the `llvmPackages` Mesa is built against, which is `llvmPackages_21` (21.1.8). On AVX-512 hosts whose CPU LLVM tunes as znver4/znver5 (AMD EPYC 9V74, 9V45; GitHub's `ubuntu-latest` runners hand these out), LLVM 21.1.8 miscompiles: it rematerializes the VEX-only `AVX2_SETALLONES` (an all-ones vector) into a VR256X register and assigns it ymm16-31. VEX can't encode those registers, so the emitted `vpcmpeqd` writes ymm(N-16) and the intended register keeps stale data. In our case that stale value was the -1 that llvmpipe's integer-division guard puts in place of zero divisors, so a fragment shader that divides only behind a branch trapped with SIGFPE inside the JIT. The details are in mesa/mesa#16702 (now closed as an LLVM bug).

LLVM 22 fixes this: llvm/llvm-project#169009 (d14840779bf9, "[X86][AVX512] Add pseudos for `AVX512_*_SETALLONES`") gives all-ones values in ymm16-31 an EVEX pseudo (`vpternlogd`). It is in llvmorg-22.1.0, not in 21.1.8. `llvmPackages_22` and `llvmPackages_23` from nixpkgs compile the reproducer below cleanly.

### Steps to reproduce

No AVX-512 hardware is needed. The machine verifier catches it on any x86-64 host:

```
curl -LO https://raw.githubusercontent.com/stubbedev/lys-lib/2cc91257b9a45775cdd0df5d9a265e128f3e9e91/repro/mesa-16702/setallones-ymm16-31.ll
nix shell nixpkgs#llvmPackages_21.llvm -c llc -O2 -mtriple=x86_64-unknown-linux-gnu -mcpu=znver4 -code-model=large -verify-machineinstrs -filetype=null setallones-ymm16-31.ll
nix shell nixpkgs#llvmPackages_22.llvm -c llc -O2 -mtriple=x86_64-unknown-linux-gnu -mcpu=znver4 -code-model=large -verify-machineinstrs -filetype=null setallones-ymm16-31.ll
```

The file is 191 lines of IR, reduced with `llvm-reduce` from a module llvmpipe generated. `-code-model=large` is what llvmpipe uses. Without `-verify-machineinstrs`, LLVM 21 assigns `$ymm29` and emits `c4 01 15 76 ed` (`vpcmpeqd %ymm13,%ymm13,%ymm13`).

### Expected behaviour

Mesa's JIT generates correct AVX-512 code, as it does with LLVM 22.

### Relevant log output

```
*** Bad machine code: Illegal virtual register for instruction ***
- function:    fs_variant_partial
- instruction: 7540B	%584:vr256x = AVX2_SETALLONES
- operand 0:   %584:vr256x
LLVM ERROR: Found 1 machine code errors.
```

(LLVM 21.1.8. With LLVM 22.1.8 and 23.1.3: no errors.)

### Additional context

- In the full shader, the faulting code is identical, instruction for instruction, to `llc`'s compile of the IR llvmpipe printed, on every crashing runner (12-runner runs, AMD Zen 4/5 native and Intel forced to znver4). Code tuned for sapphirerapids, or for AVX2, never crashed. Write-up and tooling: https://github.com/stubbedev/lys-lib/tree/2cc91257b9a45775cdd0df5d9a265e128f3e9e91/repro/mesa-16702
- d14840779bf9 applies cleanly to `llvmPackages_21.llvm.src` (`git apply --check`), but I have not built or tested a patched LLVM 21. The options I can see are building Mesa against `llvmPackages_22`, or backporting the commit to `llvmPackages_21`. I don't know which fits nixpkgs better.
- Any Mesa linked against LLVM 21 on an AVX-512 machine LLVM tunes as znver4/znver5 is affected, not just CI.

### System metadata

- system: `"x86_64-linux"`
- nix: 2.34.9, crashing hosts: GitHub `ubuntu-latest` with nix from cachix/install-nix-action

### Notify maintainers

@K900 @vcunat (mesa), @NixOS/llvm

### Disclosure

The investigation, the reduction and this report were done with the help of an AI assistant (Claude Code). I reviewed the findings and this text before submitting.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581063
