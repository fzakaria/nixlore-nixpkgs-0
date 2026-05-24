From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vimPlugins.blink-pairs_0.4.1_=E2=86=92_0.5.?= =?utf-8?q?0?=
Date: Sun, 24 May 2026 05:42:25 +0000
Message-ID: <510620.c4527522448@nixpkgs.nixlore.dev>
In-Reply-To: <510620@nixpkgs.nixlore.dev>
References: <510620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510620#issuecomment-4527522448
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.4.1 now fails to build:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4hmvvy1nz0z626brhb5gfw3q4a3p7wq6-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/blink-pairs-0.4.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling autocfg v1.4.0
   Compiling proc-macro2 v1.0.94
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.171
   Compiling shlex v1.3.0
   Compiling parking_lot_core v0.9.10
   Compiling cfg-if v1.0.0
   Compiling pkg-config v0.3.32
   Compiling smallvec v1.14.0
   Compiling scopeguard v1.2.0
   Compiling either v1.15.0
   Compiling memchr v2.7.4
   Compiling rustc-hash v2.1.1
   Compiling blink_pairs v0.1.0 (/build/source)
   Compiling cc v1.2.17
   Compiling itertools v0.14.0
   Compiling lock_api v0.4.12
   Compiling num-traits v0.2.19
   Compiling bstr v1.11.3
   Compiling quote v1.0.40
   Compiling parking_lot v0.12.3
   Compiling syn v2.0.100
   Compiling mlua-sys v0.6.7
   Compiling mlua_derive v0.10.1
   Compiling matcher-macros v0.1.0 (/build/source/matcher)
   Compiling mlua v0.10.3
error[E0432]: unresolved imports `std::simd::LaneCount`, `std::simd::SupportedLaneCount`
 --> src/parser/tokenize.rs:4:32
  |
4 |     simd::{cmp::SimdPartialEq, LaneCount, Simd, SupportedLaneCount},
  |                                ^^^^^^^^^        ^^^^^^^^^^^^^^^^^^ no `SupportedLaneCount` in `simd`
  |                                |
  |                                no `LaneCount` in `simd`

For more information about this error, try `rustc --explain E0432`.
error: could not compile `blink_pairs` (lib) due to 1 previous error
```
