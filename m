From: "KiyoNetcat" <KiyoNetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pumpkin
Date: Sat, 24 Oct 2026 23:39:00 +0000
Message-ID: <578568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578568
X-GitHub-Login: KiyoNetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

simply do `services.pumpkin.enable = true` to reproduce this build failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350395208

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/fqgkw0v38nbw32xw0ghmbdkxpqmlf7lc-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pumpkin-0.2.0+26.3-26.51-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 2 --target x86_64-unknown-linux-gnu --offline --profile release --package pumpkin
   Compiling proc-macro2 v1.0.107
   Compiling quote v1.0.47
   Compiling unicode-ident v1.0.24
   Compiling libc v0.2.189
   Compiling syn v2.0.119
   Compiling cfg-if v1.0.4
   Compiling syn v3.0.5
   Compiling zeroize_derive v1.5.0
   Compiling subtle v2.6.1

   {...omitting several lines of Compiling...}   

   Compiling pumpkin-data v0.2.0+26.3-26.51 (/build/source/crates/pumpkin-data)
   Compiling num-bigint v0.4.8
   Compiling http-body-util v0.1.5
   Compiling rtc-rtp v0.20.5
   Compiling sha2 v0.11.0
   Compiling munge_macro v0.4.7
   Compiling parking v2.2.1
   Compiling compression-core v0.4.33
   Compiling io-extras v0.19.0
   Compiling rustversion v1.0.23
   Compiling rayon-core v1.13.0
   Compiling compression-codecs v0.4.42
   Compiling event-listener v5.4.2
   Compiling munge v0.4.7
   Compiling der-parser v9.0.0
   Compiling pumpkin-macros v0.2.0+26.3-26.51 (/build/source/crates/pumpkin-macros)
   Compiling elliptic-curve v0.14.1
error: rustc interrupted by SIGSEGV, printing backtrace

/nix/store/1qg7z7i461qsv0lczc40nyi8ps6snlca-rustc-1.99.0/bin/../lib/librustc_driver-a15dcb0dc897e451.so(+0x8f92d6) [0x7ffff338a2d6]
/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6(+0x429f0) [0x7ffff28ba9f0]
/nix/store/1qg7z7i461qsv0lczc40nyi8ps6snlca-rustc-1.99.0/bin/../lib/librustc_driver-a15dcb0dc897e451.so(+0x15cecb7) [0x7ffff405fcb7]

### cycle encountered after 3 frames with period 4
/nix/store/1qg7z7i461qsv0lczc40nyi8ps6snlca-rustc-1.99.0/bin/../lib/librustc_driver-a15dcb0dc897e451.so(+0x15e42c4) [0x7ffff40752c4]
/nix/store/1qg7z7i461qsv0lczc40nyi8ps6snlca-rustc-1.99.0/bin/../lib/librustc_driver-a15dcb0dc897e451.so(+0x15fc814) [0x7ffff408d814]
/nix/store/1qg7z7i461qsv0lczc40nyi8ps6snlca-rustc-1.99.0/bin/../lib/librustc_driver-a15dcb0dc897e451.so(+0x15ccada) [0x7ffff405dada]
/nix/store/1qg7z7i461qsv0lczc40nyi8ps6snlca-rustc-1.99.0/bin/../lib/librustc_driver-a15dcb0dc897e451.so(+0x15cec4d) [0x7ffff405fc4d]
### recursed 63 times

/nix/store/1qg7z7i461qsv0lczc40nyi8ps6snlca-rustc-1.99.0/bin/../lib/librustc_driver-a15dcb0dc897e451.so(+0x15e42c4) [0x7ffff40752c4]

note: rustc unexpectedly overflowed its stack! this is a bug
note: maximum backtrace depth reached, frames may have been lost
note: we would appreciate a report at https://github.com/rust-lang/rust
help: you can increase rustc's stack size by setting RUST_MIN_STACK=33554432
   Compiling rend v0.5.4

thread 'main' (6642) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
rustc was terminated by a deadly signal
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `pumpkin-data` (lib)

Caused by:
  process didn't exit successfully: `/nix/store/fd7yrr5i1kp3zb7qaiqdldl2c5kgg2kk-cargo-auditable-0.7.6/bin/cargo-auditable rustc --crate-name pumpkin_data --edition=2024 crates/pumpkin-data/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C linker-plugin-lto -C codegen-units=16 '--deny=clippy::pedantic' '--deny=clippy::nursery' '--deny=clippy::cargo' '--deny=clippy::all' '--allow=clippy::while_float' '--deny=clippy::verbose_file_reads' '--deny=clippy::useless_let_if_seq' '--deny=clippy::use_self' '--deny=clippy::unwrap_used' '--allow=clippy::unused_async_trait_impl' '--allow=clippy::unreadable_literal' '--deny=clippy::unreachable' '--deny=clippy::uninit_vec' '--deny=clippy::uninit_assumed_init' '--deny=clippy::unimplemented' '--deny=clippy::undocumented_unsafe_blocks' '--deny=clippy::todo' '--allow=clippy::suspicious_operation_groupings' '--allow=clippy::suboptimal_flops' '--allow=clippy::struct_excessive_bools' '--deny=clippy::string_lit_chars_any' '--allow=clippy::single_call_fn' '--allow=clippy::similar_names' '--allow=clippy::significant_drop_tightening' '--deny=clippy::significant_drop_in_scrutinee' '--deny=clippy::set_contains_or_insert' '--deny=clippy::separated_literal_suffix' '--deny=clippy::semicolon_outside_block' '--deny=clippy::redundant_test_prefix' '--deny=clippy::redundant_clone' '--deny=clippy::rc_buffer' '--deny=clippy::ptr_as_ptr' '--deny=clippy::print_stdout' '--deny=clippy::print_stderr' '--deny=clippy::panic' '--allow=clippy::or_fun_call' '--deny=clippy::option_if_let_else' '--deny=clippy::non_zero_suggestions' '--deny=clippy::needless_pass_by_ref_mut' '--deny=clippy::needless_collect' '--deny=clippy::mut_mut' '--allow=clippy::multiple_crate_versions' '--allow=clippy::module_name_repetitions' '--allow=clippy::missing_panics_doc' '--allow=clippy::missing_errors_doc' '--deny=clippy::match_wild_err_arm' '--allow=clippy::many_single_char_names' '--allow=clippy::literal_string_with_formatting_args' '--deny=clippy::invalid_upcast_comparisons' '--deny=clippy::if_then_some_else_none' '--allow=clippy::future_not_send' '--allow=clippy::float_cmp' '--deny=clippy::fallible_impl_from' '--deny=clippy::expect_used' '--deny=clippy::equatable_if_let' '--deny=clippy::empty_structs_with_brackets' '--deny=clippy::empty_enum_variants_with_brackets' '--deny=clippy::dbg_macro' '--allow=clippy::clone_on_ref_ptr' '--deny=clippy::char_lit_as_u8' '--allow=clippy::cast_sign_loss' '--deny=clippy::cast_ptr_alignment' '--allow=clippy::cast_precision_loss' '--allow=clippy::cast_possible_wrap' '--allow=clippy::cast_possible_truncation' '--allow=clippy::cast_lossless' '--allow=clippy::cargo_common_metadata' '--deny=clippy::branches_sharing_code' --cfg 'feature="advancement"' --cfg 'feature="attributes"' --cfg 'feature="bedrock_biome"' --cfg 'feature="bedrock_creative"' --cfg 'feature="biome"' --cfg 'feature="block"' --cfg 'feature="block_transformer"' --cfg 'feature="carver"' --cfg 'feature="chunk"' --cfg 'feature="chunk_status"' --cfg 'feature="composter"' --cfg 'feature="configured_feature"' --cfg 'feature="damage"' --cfg 'feature="data_component"' --cfg 'feature="default"' --cfg 'feature="dimension"' --cfg 'feature="dye_color"' --cfg 'feature="effect"' --cfg 'feature="enchantment"' --cfg 'feature="entity"' --cfg 'feature="entity_pose"' --cfg 'feature="entity_status"' --cfg 'feature="entity_type"' --cfg 'feature="environment_attribute"' --cfg 'feature="flower_pot"' --cfg 'feature="fluid"' --cfg 'feature="game_event"' --cfg 'feature="game_rules"' --cfg 'feature="item"' --cfg 'feature="jukebox_song"' --cfg 'feature="map_color"' --cfg 'feature="map_decoration"' --cfg 'feature="material_rule"' --cfg 'feature="message_type"' --cfg 'feature="meta_data_type"' --cfg 'feature="noise_parameter"' --cfg 'feature="noise_router"' --cfg 'feature="noise_settings"' --cfg 'feature="packet"' --cfg 'feature="particle"' --cfg 'feature="placed_feature"' --cfg 'feature="potion"' --cfg 'feature="potion_brewing"' --cfg 'feature="recipes"' --cfg 'feature="registry"' --cfg 'feature="scoreboard"' --cfg 'feature="screen"' --cfg 'feature="slot_ranges"' --cfg 'feature="sound"' --cfg 'feature="spawn_egg"' --cfg 'feature="statistic"' --cfg 'feature="structures"' --cfg 'feature="tag"' --cfg 'feature="tracked_data"' --cfg 'feature="translation"' --cfg 'feature="trial_spawner"' --cfg 'feature="villager"' --cfg 'feature="world"' --cfg 'feature="world_event"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("advancement", "attributes", "bedrock_biome", "bedrock_creative", "biome", "block", "block_transformer", "carver", "chunk", "chunk_gen_settings", "chunk_status", "composter", "configured_feature", "damage", "data_component", "default", "dimension", "dye_color", "effect", "enchantment", "entity", "entity_pose", "entity_status", "entity_type", "environment_attribute", "flower_pot", "fluid", "game_event", "game_rules", "item", "jukebox_song", "map_color", "map_decoration", "material_rule", "message_type", "meta_data_type", "noise_parameter", "noise_router", "noise_settings", "packet", "particle", "placed_feature", "potion", "potion_brewing", "recipes", "registry", "scoreboard", "screen", "slot_ranges", "sound", "spawn_egg", "statistic", "structures", "tag", "tracked_data", "translation", "trial_spawner", "villager", "world", "world_event"))' -C metadata=72cf3a88bd71d56a -C extra-filename=-7e8fb4ae28f33fbf --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern crc_fast=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libcrc_fast-b078cdc2d3d5ac87.rlib --extern phf=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libphf-8e7c1cffe61a35c6.rmeta --extern pumpkin_nbt=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpumpkin_nbt-35f293a80a8206ab.rmeta --extern pumpkin_util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libpumpkin_util-8a8ec59ca153475f.rmeta --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-6f972bb706dfd7b2.rmeta --extern serde=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libserde-0c0efe67df3b97f4.rmeta -Cforce-frame-pointers=yes` (exit status: 101)
warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/kiyo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/kiyo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/kiyo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/kiyo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kifn6scbsbsa88p44mf49hxx3mkrd38x-lix-2.95.4/share`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`

### Notify maintainers

@DerGrumpf @06kellyjac

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578568
