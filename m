From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdotool
Date: Tue, 27 Jan 2026 10:59:29 +0000
Message-ID: <484350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484350
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add `kdotool` to system or user packages

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319949564

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/yh64gm81w84va8zc7bz55ia9q5ss0bzs-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/kdotool-0.2.2-pre-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling proc-macro2 v1.0.69
   Compiling unicode-ident v1.0.12
   Compiling thiserror v1.0.50
   Compiling memchr v2.6.4
   Compiling rustix v0.38.25
   Compiling ucd-trie v0.1.6
   Compiling siphasher v0.3.11
   Compiling rand_core v0.6.4
   Compiling bitflags v2.4.1
   Compiling serde v1.0.193
   Compiling linux-raw-sys v0.4.11
   Compiling autocfg v1.1.0
   Compiling pkg-config v0.3.27
   Compiling once_cell v1.18.0
   Compiling serde_json v1.0.108
   Compiling regex-syntax v0.8.2
   Compiling libc v0.2.150
   Compiling itoa v1.0.9
   Compiling log v0.4.20
   Compiling ryu v1.0.15
   Compiling anyhow v1.0.75
   Compiling cfg-if v1.0.0
   Compiling rand v0.8.5
   Compiling termcolor v1.4.0
   Compiling phf_shared v0.11.2
   Compiling iana-time-zone v0.1.58
   Compiling humantime v2.1.0
   Compiling fastrand v2.0.1
   Compiling lexopt v0.3.0
   Compiling num-traits v0.2.17
   Compiling libdbus-sys v0.2.5
   Compiling aho-corasick v1.1.2
   Compiling phf_generator v0.11.2
   Compiling quote v1.0.33
   Compiling syn v2.0.39
   Compiling dbus v0.9.7
   Compiling chrono v0.4.31
   Compiling regex-automata v0.4.3
   Compiling is-terminal v0.4.9
   Compiling tempfile v3.8.1
   Compiling thiserror-impl v1.0.50
   Compiling serde_derive v1.0.193
   Compiling phf_macros v0.11.2
   Compiling regex v1.10.2
   Compiling phf v0.11.2
   Compiling env_logger v0.10.1
   Compiling pest v2.7.5
   Compiling pest_meta v2.7.5
   Compiling pest_generator v2.7.5
   Compiling pest_derive v2.7.5
   Compiling handlebars v4.5.0
   Compiling kdotool v0.2.1 (/build/source)
error: this function depends on never type fallback being `()`
   --> src/main.rs:553:1
    |
553 | fn main() -> anyhow::Result<()> {
    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in Rust 2024 and in a future release in all editions!
    = note: for more information, see <https://doc.rust-lang.org/edition-guide/rust-2024/never-type-fallback.html>
    = help: specify the types explicitly
note: in edition 2024, the requirement `!: ReadAll` will fail
   --> src/main.rs:635:20
    |
635 |         kwin_proxy.method_call(
    |                    ^^^^^^^^^^^
    = note: `#[deny(dependency_on_unit_never_type_fallback)]` (part of `#[deny(rust_2024_compatibility)]`) on by default
help: use `()` annotations to avoid fallback changes
    |
635 ~         kwin_proxy.method_call::<(), _, _, _>(
636 |             "org.kde.kwin.Scripting",
...
686 |     // setup message receiver
687 ~     let _receiver_thread = std::thread::spawn::<_, ()>(move || {
688 |         let _receiver = self_conn.start_receive(
...
707 |     let start_time = chrono::Local::now();
708 ~     script_proxy.method_call::<(), _, _, _>("org.kde.kwin.Script", "run", ())?;
709 |     if context.shortcut.is_empty() {
710 ~         script_proxy.method_call::<(), _, _, _>("org.kde.kwin.Script", "stop", ())?;
    |

warning: hiding a lifetime that's elided elsewhere is confusing
 --> src/parser.rs:8:31
  |
8 | pub fn next_maybe_num(parser: &mut Parser) -> anyhow::Result<Option<lexopt::Arg>> {
  |                               ^^^^^^^^^^^                           ^^^^^^^^^^^ the same lifetime is hidden here
  |                               |
  |                               the lifetime is elided here
  |
  = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
  = note: `#[warn(mismatched_lifetime_syntaxes)]` on by default
help: use `'_` for type paths
  |
8 | pub fn next_maybe_num(parser: &mut Parser) -> anyhow::Result<Option<lexopt::Arg<'_>>> {
  |                                                                                ++++

warning: `kdotool` (bin "kdotool") generated 1 warning
error: could not compile `kdotool` (bin "kdotool") due to 2 previous errors; 1 warning emitted
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lippiece/.config/nix/nix.conf:/nix/store/1vfr0x6az7qkpvlim4p12jsaqxrpmmik-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/xsar59hcn60nxlfdj14jsjskfskfmscp-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/q5npvajpn57nim28rbjiy3jp2g64dkps-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/home/lippiece/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lippiece/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lippiece/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lippiece/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nscyf9cwhkzzczlhgm397nd240yfvgvs-lix-2.94.0/share`
 - channels(root): `""`
 - nixpkgs: `/home/lippiece/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@kotatsuyaki

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484350
