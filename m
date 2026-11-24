From: "mustakimali" <mustakimali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ladybird: crashes with SIGILL on CPUs without AVX-512 (built with -march=native)
Date: Tue, 24 Nov 2026 17:05:08 +0000
Message-ID: <592645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592645
X-GitHub-Login: mustakimali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`ladybird` from `cache.nixos.org` crashes immediately on startup with `illegal hardware instruction` (SIGILL) on x86_64 CPUs without AVX-512.

The binary contains AVX-512 instructions that execute unconditionally. Upstream's `Meta/CMake/compile_options.cmake` compiles with `-march=native` / `-Ctarget-cpu=native` unless `LADYBIRD_BASELINE_CPU_TARGET` is set. The nixpkgs package does not set it, so the Hydra binary targets the build machine's CPU instead of a portable baseline.

### Steps to reproduce

1. On an x86_64 machine without AVX-512 (Intel Core i9-9980HK, `grep -c avx512 /proc/cpuinfo` -> 0), install `ladybird` from nixos-unstable (`0-unstable-2026-10-14`, substituted from cache.nixos.org).
2. Run `Ladybird`.

Result: `illegal hardware instruction (core dumped)` with no other output.

### Analysis

`strace` shows `SIGILL` with `si_code=ILL_ILLOPN`. The faulting address is in `lib/liblagom-url.so.0`, inside `liburl_rust::url::parser::run_basic_url_parser`:
```
18930a: vzeroupper
18930d: call <UrlInput::append_ascii_to>
...
18932d: vbroadcasti32x4 0x108ad9(%rip),%zmm11   <- fault
```
`vbroadcasti32x4 ... %zmm` is an AVX-512 instruction, hit on the first URL parse.

### Suggested fix

Add to `cmakeFlags` in `pkgs/by-name/la/ladybird/package.nix`:
```nix
(lib.cmakeBool "LADYBIRD_BASELINE_CPU_TARGET" true)
```
Upstream then uses `-march=x86-64-v2` and `-Ctarget-cpu=x86-64-v2` for x86_64, which is the intended setting for distributed binaries. Not yet verified by a local rebuild.

### Metadata

- system: `x86_64-linux`
- nixpkgs: nixos-unstable, `ladybird` 0-unstable-2026-10-14

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592645
