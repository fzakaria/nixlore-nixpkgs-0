From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] skim: 0.20.4 -> 0.20.5
Date: Wed, 20 Aug 2025 20:32:20 +0000
Message-ID: <435352.c3208004300@nixpkgs.nixlore.dev>
In-Reply-To: <435352@nixpkgs.nixlore.dev>
References: <435352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435352#issuecomment-3208004300
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires a feature stabilized in Rust 1.88, so it can't be (easily) backported

Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/h9wzxh0qpzi3g2gaq5fm9m3m3j5v9fa7-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/skim-0.20.5-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.174
   Compiling cfg-if v1.0.1
   Compiling crossbeam-utils v0.8.21
   Compiling memchr v2.7.5
   Compiling utf8parse v0.2.2
   Compiling strsim v0.11.1
   Compiling regex-syntax v0.8.5
   Compiling fnv v1.0.7
   Compiling ident_case v1.0.1
   Compiling zerocopy v0.8.26
   Compiling anstyle v1.0.11
   Compiling autocfg v1.5.0
   Compiling anstyle-parse v0.2.7
   Compiling is_terminal_polyfill v1.70.1
   Compiling pulldown-cmark v0.13.0
   Compiling anstyle-query v1.1.4
   Compiling colorchoice v1.0.4
   Compiling getrandom v0.3.3
   Compiling anstream v0.6.20
   Compiling bitflags v2.9.1
   Compiling unicase v2.8.1
   Compiling cfg_aliases v0.2.1
   Compiling num-traits v0.2.19
   Compiling nix v0.29.0
   Compiling aho-corasick v1.1.3
   Compiling rustix v1.0.8
   Compiling heck v0.5.0
   Compiling quote v1.0.40
   Compiling crossbeam-epoch v0.9.18
   Compiling rayon-core v1.12.1
   Compiling log v0.4.27
   Compiling syn v2.0.104
   Compiling clap_lex v0.7.5
   Compiling crossbeam-deque v0.8.6
   Compiling crossbeam-channel v0.5.15
   Compiling clap_builder v4.5.43
   Compiling either v1.15.0
   Compiling iana-time-zone v0.1.63
   Compiling linux-raw-sys v0.9.4
   Compiling powerfmt v0.2.0
   Compiling deranged v0.4.0
   Compiling crossbeam-queue v0.3.12
   Compiling thread_local v1.1.9
   Compiling regex-automata v0.4.9
   Compiling dirs-sys-next v0.1.2
   Compiling ppv-lite86 v0.2.21
   Compiling rand_core v0.9.3
   Compiling dirs-next v2.0.0
   Compiling term v0.7.0
   Compiling chrono v0.4.41
   Compiling unicode-width v0.2.1
   Compiling rand_chacha v0.9.0
   Compiling bitflags v1.3.2
   Compiling hashbrown v0.15.5
   Compiling time-core v0.1.4
   Compiling env_home v0.1.0
   Compiling arrayvec v0.7.6
   Compiling jiff v0.2.15
   Compiling equivalent v1.0.2
   Compiling once_cell v1.21.3
   Compiling skim-common v0.2.0 (/build/source/skim-common)
   Compiling num-conv v0.1.0
   Compiling lazy_static v1.5.0
   Compiling time v0.3.41
   Compiling defer-drop v1.3.0
   Compiling which v7.0.3
   Compiling timer v0.2.0
   Compiling indexmap v2.10.0
   Compiling darling_core v0.20.11
   Compiling vte v0.15.0
   Compiling rand v0.9.2
   Compiling skim-tuikit v0.6.6 (/build/source/skim-tuikit)
   Compiling rayon v1.10.0
error[E0658]: `let` expressions in this position are unstable
   --> skim-tuikit/src/input.rs:447:12
    |
447 |         if let Some(pos_semi) = pos_semi
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> skim-tuikit/src/input.rs:448:16
    |
448 |             && let Some(pos_r) = pos_r
    |                ^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
  --> skim-tuikit/src/output.rs:58:12
   |
58 |         if let Some(cmd) = self.terminfo.strings.get(cap)
   |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
  --> skim-tuikit/src/output.rs:59:16
   |
59 |             && let Ok(s) = expand(cmd, params, &mut Variables::new())
   |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

   Compiling fuzzy-matcher v0.3.7
   Compiling crossbeam v0.8.4
   Compiling beef v0.5.2
   Compiling shlex v1.3.0
For more information about this error, try `rustc --explain E0658`.
error: could not compile `skim-tuikit` (lib) due to 4 previous errors
warning: build failed, waiting for other jobs to finish...
```
