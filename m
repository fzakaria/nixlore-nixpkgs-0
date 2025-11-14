From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: veloren
Date: Fri, 14 Nov 2025 12:07:29 +0000
Message-ID: <461548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461548
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I updated and rebuilt to the latest vesion of nixos-unstable.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313274874

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lyvrhjgg7sh1rcyr56lc17dvm7k22b6r-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/x0vifa2c0m5h6nq43m6ynq4g7rpy14m4-fix-on-rust-stable.patch
patching file common/net/src/lib.rs
patching file common/systems/src/mount.rs
patching file network/examples/fileshare/main.rs
patching file rtsim/src/lib.rs
patching file voxygen/benches/meshing_benchmark.rs
patching file voxygen/src/lib.rs
patching file voxygen/src/panic_handler.rs
patching file voxygen/src/scene/figure/cache.rs
patching file Cargo.lock
patching file common/state/Cargo.toml
patching file common/state/src/lib.rs
patching file common/state/src/plugin/module.rs
patching file voxygen/src/lib.rs
Hunk #1 succeeded at 13 (offset -1 lines).
patching file common/Cargo.toml
patching file common/src/comp/ori.rs
patching file voxygen/anim/src/plugin/mod.rs
patching file voxygen/anim/src/vek.rs
patching file voxygen/src/scene/math.rs
applying patch /nix/store/3jinkj7anh0d9ns2n3wpffzmr88vg2hz-fix-assets-path.patch
patching file common/assets/src/lib.rs
Hunk #1 succeeded at 400 (offset 19 lines).
fn main() {
  println!("cargo:rustc-check-cfg=cfg(nightly)");
  println!("cargo:rustc-cfg=nightly");
}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/veloren-0.17.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features --features=default-publish
   Compiling proc-macro2 v1.0.89
   Compiling unicode-ident v1.0.13
   Compiling serde v1.0.219
   Compiling cfg-if v1.0.0
   Compiling libc v0.2.164
   Compiling autocfg v1.4.0
   Compiling once_cell v1.20.1
   Compiling log v0.4.22
   Compiling shlex v1.3.0
   Compiling quote v1.0.37
   Compiling syn v2.0.87
   Compiling itoa v1.0.15
   Compiling byteorder v1.5.0
   Compiling version_check v0.9.5
   Compiling jobserver v0.1.32
   Compiling crossbeam-utils v0.8.20
   Compiling cc v1.1.22
   Compiling getrandom v0.2.15
   Compiling memchr v2.7.4
   Compiling pkg-config v0.3.31
   Compiling either v1.13.0
   Compiling num-traits v0.2.19
   Compiling pin-project-lite v0.2.14
   Compiling thiserror v1.0.64
   Compiling crossbeam-epoch v0.9.18
   Compiling rayon-core v1.12.1
   Compiling crossbeam-deque v0.8.5
   Compiling rustix v0.38.44
   Compiling linux-raw-sys v0.4.14
   Compiling bitflags v1.3.2
   Compiling rayon v1.10.0
   Compiling synstructure v0.13.1
   Compiling lazy_static v1.5.0
   Compiling foldhash v0.1.3
   Compiling equivalent v1.0.1
   Compiling tracing-core v0.1.32
   Compiling slab v0.4.9
   Compiling allocator-api2 v0.2.18
   Compiling ahash v0.8.11
   Compiling scopeguard v1.2.0
   Compiling rand_core v0.6.4
   Compiling crc32fast v1.4.2
   Compiling serde_derive v1.0.219
   Compiling zerocopy-derive v0.7.35
   Compiling thiserror-impl v1.0.64
   Compiling zerofrom-derive v0.1.5
   Compiling zerocopy v0.7.35
   Compiling tracing-attributes v0.1.27
   Compiling yoke-derive v0.7.5
   Compiling zerovec-derive v0.10.3
   Compiling tracing v0.1.40
   Compiling displaydoc v0.2.5
   Compiling bytemuck_derive v1.7.1
   Compiling ppv-lite86 v0.2.20
   Compiling libloading v0.8.5
   Compiling rand_chacha v0.3.1
   Compiling zerofrom v0.1.5
   Compiling lock_api v0.4.12
   Compiling rand v0.8.5
   Compiling bytemuck v1.18.0
   Compiling stable_deref_trait v1.2.0
   Compiling yoke v0.7.5
   Compiling futures-core v0.3.30
   Compiling zerovec v0.10.4
   Compiling futures-sink v0.3.30
   Compiling simd-adler32 v0.3.7
   Compiling heck v0.5.0
   Compiling bytes v1.7.2
   Compiling ttf-parser v0.24.1
   Compiling adler2 v2.0.0
   Compiling miniz_oxide v0.8.0
   Compiling tinystr v0.7.6
   Compiling hashbrown v0.14.5
   Compiling smallvec v1.13.2
   Compiling bitflags v2.6.0
   Compiling hashbrown v0.15.4
   Compiling arrayvec v0.7.6
   Compiling owned_ttf_parser v0.24.0
   Compiling icu_provider_macros v1.5.0
   Compiling indexmap v2.10.0
   Compiling ab_glyph_rasterizer v0.1.8
   Compiling anyhow v1.0.98
   Compiling semver v1.0.23
   Compiling ryu v1.0.18
   Compiling ab_glyph v0.2.28
   Compiling dlib v0.5.2
   Compiling mio v1.0.2
   Compiling syn v1.0.109
   Compiling typenum v1.17.0
   Compiling base64 v0.21.7
   Compiling paste v1.0.15
   Compiling futures-channel v0.3.30
   Compiling futures-macro v0.3.30
   Compiling pin-utils v0.1.0
   Compiling rustversion v1.0.17
   Compiling serde_json v1.0.128
   Compiling futures-io v0.3.30
   Compiling futures-task v0.3.30
   Compiling futures-util v0.3.30
   Compiling num-integer v0.1.46
   Compiling slotmap v1.0.7
   Compiling dirs-sys-next v0.1.2
   Compiling generic-array v0.14.7
   Compiling scoped-tls v1.0.1
   Compiling downcast-rs v1.2.1
   Compiling uuid v1.10.0
   Compiling flate2 v1.0.34
   Compiling fdeflate v0.3.5
   Compiling aho-corasick v1.1.3
   Compiling socket2 v0.5.7
   Compiling regex-syntax v0.8.5
   Compiling minimal-lexical v0.2.1
   Compiling png v0.17.14
   Compiling nom v7.1.3
   Compiling regex-automata v0.4.8
   Compiling tokio-macros v2.4.0
   Compiling memoffset v0.6.5
   Compiling parking_lot_core v0.9.10
   Compiling cranelift-assembler-x64-meta v0.117.2
   Compiling directories-next v2.0.0
   Compiling tokio v1.40.0
   Compiling async-trait v0.1.83
   Compiling cranelift-assembler-x64 v0.117.2
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling gimli v0.31.0
   Compiling regex v1.11.0
   Compiling rustc-hash v2.0.0
   Compiling writeable v0.5.5
   Compiling xml-rs v0.8.22
   Compiling litemap v0.7.4
   Compiling percent-encoding v2.3.1
   Compiling siphasher v0.3.11
   Compiling termcolor v1.4.1
   Compiling phf_shared v0.11.2
   Compiling icu_locid v1.5.0
   Compiling wayland-scanner v0.29.5
   Compiling digest v0.10.7
   Compiling parking_lot v0.12.3
   Compiling ron v0.8.1
   Compiling wasmtime-versioned-export-macros v30.0.2
   Compiling filetime v0.2.25
   Compiling fxhash v0.2.1
   Compiling object v0.36.7
   Compiling pulley-interpreter v30.0.2
   Compiling cpufeatures v0.2.14
   Compiling sha2 v0.10.8
   Compiling phf_generator v0.11.2
   Compiling icu_provider v1.5.0
   Compiling cranelift-bitset v0.117.2
   Compiling cranelift-isle v0.117.2
   Compiling icu_locid_transform_data v1.5.0
   Compiling fnv v1.0.7
   Compiling libm v0.2.8
   Compiling icu_locid_transform v1.5.0
   Compiling phf_codegen v0.11.2
   Compiling parse-zoneinfo v0.3.1
   Compiling nix v0.24.3
   Compiling xattr v1.3.1
   Compiling rustc_version v0.4.1
   Compiling bincode v1.3.3
   Compiling icu_collections v1.5.0
   Compiling spin v0.9.8
   Compiling bumpalo v3.16.0
   Compiling approx v0.5.1
   Compiling num_cpus v1.16.0
   Compiling static_assertions v1.1.0
   Compiling mint v0.5.9
   Compiling ahash v0.4.8
   Compiling io-lifetimes v2.0.3
   Compiling zune-core v0.4.12
   Compiling macro_rules_attribute-proc_macro v0.1.3
   Compiling icu_properties_data v1.5.0
   Compiling iana-time-zone v0.1.61
   Compiling target-lexicon v0.13.2
   Compiling cranelift-codegen-shared v0.117.2
   Compiling cranelift-codegen-meta v0.117.2
   Compiling macro_rules_attribute v0.1.3
   Compiling icu_properties v1.5.1
   Compiling zune-jpeg v0.4.13
   Compiling hashbrown v0.9.1
   Compiling vek v0.17.1
   Compiling tar v0.4.42
   Compiling chrono-tz-build v0.4.0
   Compiling cranelift-entity v0.117.2
   Compiling tynm v0.1.10
   Compiling nougat-proc_macros v0.2.4
   Compiling shred-derive v0.7.0
   Compiling ring v0.17.8
   Compiling zstd-sys v2.0.13+zstd.1.5.6
   Compiling wayland-sys v0.29.5
   Compiling encoding_rs v0.8.34
   Compiling utf16_iter v1.0.5
   Compiling rustls-pki-types v1.10.0
   Compiling icu_normalizer_data v1.5.0
   Compiling rustc-demangle v0.1.24
   Compiling atomic_refcell v0.1.13
   Compiling write16 v1.0.0
   Compiling xcursor v0.3.8
   Compiling utf8_iter v1.0.4
   Compiling byteorder-lite v0.1.0
   Compiling sync_file v0.2.9
   Compiling rustc-hash v1.1.0
   Compiling assets_manager v0.12.1
   Compiling image v0.25.2
   Compiling icu_normalizer v1.5.0
   Compiling shred v0.16.1
   Compiling cranelift-codegen v0.117.2
   Compiling nougat v0.2.4
   Compiling wasmtime-math v30.0.2
   Compiling chrono-tz v0.10.0
   Compiling wavefront v0.2.3
   Compiling form_urlencoded v1.2.1
   Compiling veloren-common-base v0.10.0 (/build/source/common/base)
   Compiling dot_vox v5.1.1
   Compiling specs-derive v0.4.1 (https://github.com/amethyst/specs.git?rev=4e2da1df29ee840baa9b936593c45592b7c9ae27#4e2da1df)
   Compiling strum_macros v0.26.4
   Compiling toml_datetime v0.6.8
   Compiling serde_spanned v0.6.8
   Compiling hibitset v0.6.4
   Compiling ordered-float v4.3.0
   Compiling itertools v0.12.1
   Compiling itertools v0.13.0
   Compiling crossbeam-queue v0.3.11
   Compiling tuple_utils v0.4.0
   Compiling winnow v0.6.20
   Compiling arbitrary v1.4.1
   Compiling io-extras v0.18.3
   Compiling wasmparser v0.224.1
   Compiling ipnet v2.10.0
   Compiling shrev v1.1.3
   Compiling toml_edit v0.22.22
   Compiling specs v0.20.0 (https://github.com/amethyst/specs.git?rev=4e2da1df29ee840baa9b936593c45592b7c9ae27#4e2da1df)
   Compiling cranelift-control v0.117.2
   Compiling strum v0.26.3
   Compiling veloren-common-assets v0.10.0 (/build/source/common/assets)
warning: hiding a lifetime that's elided elsewhere is confusing
  --> common/assets/src/fs.rs:46:13
   |
46 |     fn read(&self, id: &str, ext: &str) -> io::Result<FileContent> {
   |             ^^^^^ the lifetime is elided here         ----------- the same lifetime is hidden here
   |
   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
   = note: `#[warn(mismatched_lifetime_syntaxes)]` on by default
help: use `'_` for type paths
   |
46 |     fn read(&self, id: &str, ext: &str) -> io::Result<FileContent<'_>> {
   |                                                                  ++++

warning: `veloren-common-assets` (lib) generated 1 warning
   Compiling phf v0.11.2
   Compiling idna_adapter v1.2.0
   Compiling cranelift-bforest v0.117.2
   Compiling chrono v0.4.38
   Compiling regalloc2 v0.11.2
   Compiling addr2line v0.24.1
   Compiling wayland-client v0.29.5
   Compiling veloren-common-i18n v0.1.0 (/build/source/common/i18n)
   Compiling serde_repr v0.1.19
   Compiling enum-map-derive v0.17.0
   Compiling wayland-sys v0.31.5
   Compiling wasm-encoder v0.224.1
   Compiling cap-primitives v3.4.1
   Compiling strsim v0.11.1
   Compiling powerfmt v0.2.0
   Compiling zstd-safe v7.2.1
   Compiling veloren-common v0.10.0 (/build/source/common)
   Compiling cobs v0.2.3
   Compiling ident_case v1.0.1
   Compiling arrayref v0.3.9
   Compiling untrusted v0.9.0
   Compiling wasm-encoder v0.236.0
   Compiling cpp_demangle v0.4.4
   Compiling ambient-authority v0.0.2
   Compiling darling_core v0.20.10
   Compiling postcard v1.0.10
   Compiling deranged v0.3.11
   Compiling enum-map v2.7.3
   Compiling idna v1.0.3
   Compiling wayland-commons v0.29.5
   Compiling toml v0.8.19
   Compiling fs-set-times v0.20.1
   Compiling futures-executor v0.3.30
   Compiling num-derive v0.4.2
   Compiling wayland-backend v0.3.7
   Compiling ittapi-sys v0.4.0
   Compiling id-arena v2.2.1
   Compiling leb128fmt v0.1.0
   Compiling vec_map v0.8.2
   Compiling base64 v0.22.1
   Compiling time-core v0.1.2
   Compiling unicode-xid v0.2.6
   Compiling leb128 v0.2.5
   Compiling spin_sleep v1.2.1
   Compiling num-conv v0.1.0
   Compiling roots v0.0.8
   Compiling rustls v0.23.19
   Compiling maybe-owned v0.3.4
   Compiling unicode-width v0.2.0
error: let chains are only allowed in Rust 2024 or later
   --> common/src/combat.rs:917:8
    |
917 |       if let (Some(attacker_auras), Some(target_auras)) = (
    |  ________^
918 | |         entered_auras.get(attacker_owner),
919 | |         entered_auras.get(target_owner),
920 | |     ) && attacker_auras
    | |_____^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/comp/body/ship.rs:310:32
    |
310 | ...                   if let Some(block) = spec.custom_indices.get(&i.get())
    |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/comp/buff.rs:976:16
    |
976 |               && let Some((other_buff, key)) =
    |  ________________^
977 | |                 other_key.and_then(|key| Some((self.buffs.get_mut(key)?, key)))
    | |_______________________________________________________________________________^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/comp/group.rs:428:16
    |
428 |             if let Some(special_group) = alignments.get(member).and_then(|a| a.group())
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
    --> common/src/comp/inventory/mod.rs:1063:20
     |
1063 |                   && let Some((_unequip_time, count)) =
     |  ____________________^
1064 | |                     recently_unequipped_items.get_mut(&item.item_definition_id())
     | |_________________________________________________________________________________^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/comp/skillset/mod.rs:500:20
    |
500 |                 if let Some(skill_group) = this.skill_groups.get(&skill_group_kind)
    |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:123:19
    |
123 |         } else if let Some(interactor) = entity(this.interactor)
    |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:124:16
    |
124 |             && let Some(target) = entity(this.target)
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:131:20
    |
131 |                 && let Some(pos) = positions.get(interactor)
    |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:132:20
    |
132 |                 && let Some(target_pos) = positions.get(target)
    |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:197:12
    |
197 |         if let Some(interactor) = entity(this.interactor)
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:198:16
    |
198 |             && let Some(target) = entity(this.target)
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:200:16
    |
200 |             && let Some(interactors) = interactors.get(target)
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:204:16
    |
204 |             && let Some(pos) = positions.get(interactor)
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:205:16
    |
205 |             && let Some(target_pos) = positions.get(target)
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:212:16
    |
212 |               && let Some(CharacterState::Interact(crate::states::interact::Data {
    |  ________________^
213 | |                 static_data:
214 | |                     crate::states::interact::StaticData {
215 | |                         interact:
...   |
222 | |                 ..
223 | |             })) = character_states.get(interactor)
    | |__________________________________________________^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:254:12
    |
254 |           if let Some(character_state) = interactor
    |  ____________^
255 | |             .and_then(|interactor| character_states.get_mut(interactor))
256 | |             .as_deref_mut()
    | |___________________________^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/interaction.rs:257:16
    |
257 |               && let CharacterState::Interact(crate::states::interact::Data {
    |  ________________^
258 | |                 static_data:
259 | |                     crate::states::interact::StaticData {
260 | |                         interact:
...   |
268 | |                 ..
269 | |             }) = *character_state
    | |_________________________________^

error: let chains are only allowed in Rust 2024 or later
   --> common/src/states/utils.rs:635:37
    |
635 |     let (tilt_ori, efficiency) = if let Body::Ship(ship) = data.body
    |                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

warning: unnecessary parentheses around closure body
   --> common/src/comp/group.rs:121:41
    |
121 |         .filter(move |&(_e, g, _a, _u)| (*g == group))
    |                                         ^           ^
    |
    = note: `#[warn(unused_parens)]` on by default
help: remove these parentheses
    |
121 -         .filter(move |&(_e, g, _a, _u)| (*g == group))
121 +         .filter(move |&(_e, g, _a, _u)| *g == group)
    |

warning: the feature `let_chains` has been stable since 1.88.0 and no longer requires an attribute to enable
 --> common/src/lib.rs:9:5
  |
9 |     let_chains,
  |     ^^^^^^^^^^
  |
  = note: `#[warn(stable_features)]` on by default

warning: the feature `hash_extract_if` has been stable since 1.88.0 and no longer requires an attribute to enable
  --> common/src/lib.rs:16:5
   |
16 |     hash_extract_if
   |     ^^^^^^^^^^^^^^^

   Compiling time v0.3.36
   Compiling wit-parser v0.224.1
   Compiling wasmprinter v0.224.1
   Compiling rustls-pemfile v2.1.3
   Compiling futures v0.3.30
   Compiling url v2.5.4
   Compiling darling_macro v0.20.10
   Compiling rustls-webpki v0.102.8
   Compiling http v1.1.0
warning: unreachable pattern
   --> common/src/rtsim.rs:312:22
    |
310 |     #[serde(rename = "2")]
    |                      --- matches all the relevant values
311 |     Monster,
312 |     #[serde(rename = "2")]
    |                      ^^^ no value can reach this
    |
    = note: `#[warn(unreachable_patterns)]` on by default

   Compiling wasmtime-fiber v30.0.2
   Compiling wasmtime-jit-debug v30.0.2
   Compiling wayland-protocols v0.29.5
   Compiling dirs-sys v0.3.7
   Compiling raw-window-handle v0.5.2
   Compiling wasmtime-component-util v30.0.2
   Compiling wasmtime-component-macro v30.0.2
   Compiling cap-std v3.4.1
   Compiling sum_type v0.2.0
   Compiling zeroize v1.8.1
   Compiling openssl-probe v0.1.5
   Compiling subtle v2.6.1
   Compiling wasmtime-cache v30.0.2
   Compiling wast v35.0.2
   Compiling wasmtime-environ v30.0.2
   Compiling dirs v4.0.0
   Compiling http-body v1.0.1
   Compiling darling v0.20.10
warning: `veloren-common` (lib) generated 4 warnings
error: could not compile `veloren-common` (lib) due to 19 previous errors; 4 warnings emitted
warning: build failed, waiting for other jobs to finish...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`

### Notify maintainers

@rnhmjoj @tomodachi94

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461548
