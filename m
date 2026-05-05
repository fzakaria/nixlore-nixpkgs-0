From: "OddMagnet" <OddMagnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?vimPlugins.blink-pairs:_0.5.0_fails_to_build_=E2=80=94_std::sim?= =?utf-8?q?d_API_mismatch?=
Date: Tue, 05 May 2026 20:12:54 +0000
Message-ID: <517014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517014
X-GitHub-Login: OddMagnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`vimPlugins.blink-pairs` is pinned to v0.4.1. v0.5.0 (tagged 2026-03-24) adds wrap motions and <C-b> fast-wrap.

Attempted to bump locally (only `version` + `hash` updated via `nix-update`). Build fails because v0.5.0 uses `std::simd::Select` and other portable_simd APIs not present in nixpkgs's current Rust toolchain.

**Disclaimer**
I don't know much about rust, so I had Claude help me go through the output. Hopefully nothing to egregiously wrong

## Build error
```
error[E0432]: unresolved import `std::simd::Select`
 --> src/parser/tokenize.rs:4:32
  |
4 |     simd::{cmp::SimdPartialEq, Select, Simd},
  |                                ^^^^^^ no `Select` in `simd`
```
(Plus 11 other errors all related to the portable_simd API.)

## Notes

- Upstream `rust-toolchain.toml`: `channel = "nightly"` (no date pin).
- Derivation already sets `env.RUSTC_BOOTSTRAP = 1`.
- `std::simd::Select` and `LaneCount<N>: SupportedLaneCount` aren't in nixpkgs's current Rust toolchain.

## Full error output

All errors

error[E0432]: unresolved import `std::simd::Select`
 --> src/parser/tokenize.rs:4:32
  |
4 |     simd::{cmp::SimdPartialEq, Select, Simd},
  |                                ^^^^^^ no `Select` in `simd`

error[E0277]: the trait bound `LaneCount<N>: SupportedLaneCount` is not satisfied
  --> src/parser/tokenize.rs:26:16
   |
26 |     let none = Simd::<u8, N>::splat(0);
   |                ^^^^^^^^^^^^^ the nightly-only, unstable trait `SupportedLaneCount` is not implemented for `LaneCount<N>`
   |
   = help: the following other types implement trait `SupportedLaneCount`:
             LaneCount<10>
             LaneCount<11>
             LaneCount<12>
             LaneCount<13>
             LaneCount<14>
             LaneCount<15>
             LaneCount<16>
             LaneCount<17>
           and 56 others
note: required by a bound in `Simd`
  --> library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:103:0

error[E0599]: the function or associated item `splat` exists for struct `Simd<u8, N>`, but its trait bounds were not satisfied
  --> src/parser/tokenize.rs:26:31
   |
26 |     let none = Simd::<u8, N>::splat(0);
   |                               ^^^^^ function or associated item cannot be called on `Simd<u8, N>` due to unsatisfied trait bounds
   |
   = note: the following trait bounds were not satisfied:
           `LaneCount<N>: SupportedLaneCount`

error[E0277]: the trait bound `LaneCount<N>: SupportedLaneCount` is not satisfied
  --> src/parser/tokenize.rs:27:20
   |
27 |     let new_line = Simd::<u8, N>::splat(b'\n');
   |                    ^^^^^^^^^^^^^ the nightly-only, unstable trait `SupportedLaneCount` is not implemented for `LaneCount<N>`
   |
   = help: the following other types implement trait `SupportedLaneCount`:
             LaneCount<10>
             LaneCount<11>
             LaneCount<12>
             LaneCount<13>
             LaneCount<14>
             LaneCount<15>
             LaneCount<16>
             LaneCount<17>
           and 56 others
note: required by a bound in `Simd`
  --> library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:103:0

error[E0599]: the function or associated item `splat` exists for struct `Simd<u8, N>`, but its trait bounds were not satisfied
  --> src/parser/tokenize.rs:27:35
   |
27 |     let new_line = Simd::<u8, N>::splat(b'\n');
   |                                   ^^^^^ function or associated item cannot be called on `Simd<u8, N>` due to unsatisfied trait bounds
   |
   = note: the following trait bounds were not satisfied:
           `LaneCount<N>: SupportedLaneCount`

error[E0277]: the trait bound `LaneCount<N>: SupportedLaneCount` is not satisfied
  --> src/parser/tokenize.rs:28:18
   |
28 |     let escape = Simd::<u8, N>::splat(b'\\');
   |                  ^^^^^^^^^^^^^ the nightly-only, unstable trait `SupportedLaneCount` is not implemented for `LaneCount<N>`
   |
   = help: the following other types implement trait `SupportedLaneCount`:
             LaneCount<10>
             LaneCount<11>
             LaneCount<12>
             LaneCount<13>
             LaneCount<14>
             LaneCount<15>
             LaneCount<16>
             LaneCount<17>
           and 56 others
note: required by a bound in `Simd`
  --> library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:103:0

error[E0599]: the function or associated item `splat` exists for struct `Simd<u8, N>`, but its trait bounds were not satisfied
  --> src/parser/tokenize.rs:28:33
   |
28 |     let escape = Simd::<u8, N>::splat(b'\\');
   |                                 ^^^^^ function or associated item cannot be called on `Simd<u8, N>` due to unsatisfied trait bounds
   |
   = note: the following trait bounds were not satisfied:
           `LaneCount<N>: SupportedLaneCount`

error[E0277]: the trait bound `LaneCount<N>: SupportedLaneCount` is not satisfied
  --> src/parser/tokenize.rs:37:27
   |
37 |                 _ => Some(Simd::<u8, N>::splat(c)),
   |                           ^^^^^^^^^^^^^ the nightly-only, unstable trait `SupportedLaneCount` is not implemented for `LaneCount<N>`
   |
   = help: the following other types implement trait `SupportedLaneCount`:
             LaneCount<10>
             LaneCount<11>
             LaneCount<12>
             LaneCount<13>
             LaneCount<14>
             LaneCount<15>
             LaneCount<16>
             LaneCount<17>
           and 56 others
note: required by a bound in `Simd`
  --> library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:103:0

error[E0599]: the function or associated item `splat` exists for struct `Simd<u8, N>`, but its trait bounds were not satisfied
  --> src/parser/tokenize.rs:37:42
   |
37 |                 _ => Some(Simd::<u8, N>::splat(c)),
   |                                          ^^^^^ function or associated item cannot be called on `Simd<u8, N>` due to unsatisfied trait bounds
   |
   = note: the following trait bounds were not satisfied:
           `LaneCount<N>: SupportedLaneCount`

error[E0277]: the trait bound `LaneCount<N>: SupportedLaneCount` is not satisfied
  --> src/parser/tokenize.rs:50:14
   |
50 |         .map(Simd::<u8, N>::load_or_default)
   |              ^^^^^^^^^^^^^ the nightly-only, unstable trait `SupportedLaneCount` is not implemented for `LaneCount<N>`
   |
   = help: the following other types implement trait `SupportedLaneCount`:
             LaneCount<10>
             LaneCount<11>
             LaneCount<12>
             LaneCount<13>
             LaneCount<14>
             LaneCount<15>
             LaneCount<16>
             LaneCount<17>
           and 56 others
note: required by a bound in `Simd`
  --> library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:103:0

error[E0599]: the function or associated item `load_or_default` exists for struct `Simd<u8, N>`, but its trait bounds were not satisfied
  --> src/parser/tokenize.rs:50:29
   |
50 |         .map(Simd::<u8, N>::load_or_default)
   |                             ^^^^^^^^^^^^^^^ function or associated item cannot be called on `Simd<u8, N>` due to unsatisfied trait bounds
   |
   = note: the following trait bounds were not satisfied:
           `LaneCount<N>: SupportedLaneCount`

error[E0282]: type annotations needed
  --> src/parser/tokenize.rs:58:35
   |
58 |                 tokens = tokens | char.simd_eq(chunk).select(char, none);
   |                                   ^^^^ cannot infer type

Some errors have detailed explanations: E0277, E0282, E0432, E0599.
For more information about an error, try `rustc --explain E0277`.
error: could not compile `blink_pairs` (lib) due to 12 previous errors
error: Cannot build '/nix/store/h0mxyi678d0j5grp7h7k88f91kvpq8yz-blink-pairs-0.5.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/hnjzd5j25yifrp6br57x2l7aghrdwq6j-blink-pairs-0.5.0
       Last 25 log lines:
       >              LaneCount<15>
       >              LaneCount<16>
       >              LaneCount<17>
       >            and 56 others
       > note: required by a bound in `Simd`
       >   --> library/core/src/../../portable-simd/crates/core_simd/src/vector.rs:103:0
       >
       > error[E0599]: the function or associated item `load_or_default` exists for struct `Simd<u8, N>`, but its trait bounds were not satisfied
       >   --> src/parser/tokenize.rs:50:29
       >    |
       > 50 |         .map(Simd::<u8, N>::load_or_default)
       >    |                             ^^^^^^^^^^^^^^^ function or associated item cannot be called on `Simd<u8, N>` due to unsatisfied trait bounds
       >    |
       >    = note: the following trait bounds were not satisfied:
       >            `LaneCount<N>: SupportedLaneCount`
       >
       > error[E0282]: type annotations needed
       >   --> src/parser/tokenize.rs:58:35
       >    |
       > 58 |                 tokens = tokens | char.simd_eq(chunk).select(char, none);
       >    |                                   ^^^^ cannot infer type
       >
       > Some errors have detailed explanations: E0277, E0282, E0432, E0599.
       > For more information about an error, try `rustc --explain E0277`.
       > error: could not compile `blink_pairs` (lib) due to 12 previous errors
       For full logs, run:
         nix log /nix/store/h0mxyi678d0j5grp7h7k88f91kvpq8yz-blink-pairs-0.5.0.drv
error: Cannot build '/nix/store/2jx6zwy1bsn2ix05g7hv672byd29d4qv-vimplugin-blink.pairs-0.5.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bh20ipk0jasd3c2xdzzkm66zi1ifi1w6-vimplugin-blink.pairs-0.5.0
error: Build failed due to failed dependency

## Reproduce
```
nix-update vimPlugins.blink-pairs --version 0.5.0
nix-build -A vimPlugins.blink-pairs
```
cc @isabelroses

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517014
