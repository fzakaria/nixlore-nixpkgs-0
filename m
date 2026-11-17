From: "italopaesano" <italopaesano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustdesk-flutter: fix mouse input being dropped on X11
Date: Tue, 17 Nov 2026 09:37:54 +0000
Message-ID: <589424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589424
X-GitHub-Login: italopaesano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

On X11, mouse input sent by a remote client is completely ignored in `rustdesk-flutter` (no movement, no clicks, no dragging), while the keyboard works as expected. This issue does not occur on Wayland.

This PR resolves the issue with a single-line change, adding `runtimeDependencies = [ xdotool ];` to `pkgs/by-name/ru/rustdesk-flutter/package.nix`. `xdotool` was already present in `buildInputs`, but no output referenced it at runtime. Using `runtimeDependencies` leverages the standard mechanism of `buildDartApplication` and adds only `xdotool` (~214 KiB) to the closure, since all of `xdotool`'s dependencies are already present in the closure. The total count increases from 300 paths to 301.

### Other affected packages

There is a `rustdesk` (Sciter) package that has the same issue already analyzed in open PR #567486,
but `rustdesk-flutter` and `rustdesk` (Sciter) are two distinct packages and require two separate pull requests.

### Cause of the issue

Starting with version **1.4.6**, upstream replaced the `libxdo-sys` crate with a local stub that dynamically loads `libxdo` via `dlopen` using only the library name (bare soname):
```toml
# Cargo.toml
[patch.crates-io]
libxdo-sys = { path = "libs/libxdo-sys-stub" }
```
The stub refers to rustdesk#13711 in `libs/libxdo-sys-stub/src/lib.rs:106`.

Previously, the actual `libxdo-sys` crate passed a flag to the linker via its `build.rs`:
```rust
fn main() {
    println!("cargo:rustc-link-lib=xdo");
}
```
Since the stub does not have a `build.rs`, `librustdesk.so` is compiled without a `DT_NEEDED` entry for `libxdo`, and Nix does not add the path to `xdotool` to the `RUNPATH`:
```
$ patchelf --print-needed app/rustdesk/lib/librustdesk.so | wc -l
36                        # none of them is libxdo

$ patchelf --print-rpath app/rustdesk/lib/librustdesk.so \
    | tr ':' '\n' | sed 's|/nix/store/[a-z0-9]*-||'
libsodium/lib  openssl/lib  libx11/lib  libxtst/lib  zstd/lib  dbus-lib/lib
glib/lib  cairo/lib  gdk-pixbuf/lib  gtk+3/lib  libpulseaudio/lib  libopus/lib
libyuv/lib  libvpx/lib  libaom/lib  gstreamer/lib  gst-plugins-base/lib
libxcb/lib  libxfixes/lib  ffmpeg-lib/lib  libxkbcommon/lib  glibc/lib
gcc-lib/lib
                          # libx11 and libxtst are present; xdotool is not
```
### Why only the mouse stops working

In `libs/enigo/src/linux/nix_impl.rs`, all mouse functions rely exclusively on `xdo`, while the keyboard first tries `tfc` (XTEST) and falls back to `xdo` only if that fails:
```rust
fn mouse_move_to(&mut self, x: i32, y: i32) {
    if self.is_x11 { self.xdo.mouse_move_to(x, y); }
fn mouse_move_relative(&mut self, x: i32, y: i32) {
    if self.is_x11 { self.xdo.mouse_move_relative(x, y); }
fn mouse_down(&mut self, button: MouseButton) -> crate::ResultType {
    if self.is_x11 { self.xdo.mouse_down(button) }
fn mouse_up(&mut self, button: MouseButton) {
    if self.is_x11 { self.xdo.mouse_up(button) }

fn key_down(&mut self, key: Key) -> crate::ResultType {
    if self.is_x11 {
        let has_down = self.tfc_key_down_or_up(key, true, false);
        if !has_down { self.xdo.key_down(key) } else { Ok(()) }
```
Mouse calls are wrapped in the `allow_err!` macro.
`allow_err!` downgrades errors to debug level, so they are not printed.
When the stub cannot find the library, it prints an `INFO` line (the only clue).

On Wayland, the functions `setup_uinput` or `setup_rdp_input` (in `src/server/input_service.rs`) set `is_x11 = false` and configure a dedicated mouse and keyboard, effectively making the `xdo` path unreachable.
Since the two conditions `wayland_use_uinput()` and `wayland_use_rdp_input()` are complementary, on Wayland one of them is always applied: the bug is therefore limited solely to X11 sessions.
The upstream comment describes exactly this issue in `src/server/input_service.rs`, lines 764–767 of version 1.5.0.
```rust
  // enigo guessed x11 once at construction, which is what a Wayland greeter reads as, and
  // then routes the devices installed below to a null xdo that drops everything silently.
  // Reaching here means `wayland_use_uinput()` was true, so this states a fact.
  en.set_is_x11(false);
```
### Why `runtimeDependencies` instead of `patchelf` on the executable (see #567486)

Unlike the Sciter-based `rustdesk` package—where the Rust code is compiled directly into the main executable—`rustdesk-flutter` separates the C++ launcher from the Rust logic:
```
app/rustdesk/rustdesk              51 KB   flutter C++ launcher; no libxdo soname in its strings
app/rustdesk/lib/librustdesk.so    30 MB   the Rust code; carries the strings
                                           "libxdo.so.4", "libxdo.so.3", "libxdo.so"
```
Since `dlopen` is called from `librustdesk.so` with a bare name, the dynamic linker checks the `DT_RUNPATH` of the calling shared object and **does not** inherit the `DT_RUNPATH` of the executable. I verified this behavior with a minimal reproduction:
```
RUNPATH on the library that calls dlopen  →  dlopen SUCCEEDED
RUNPATH only on the executable            →  dlopen FAILED
```
Using `runtimeDependencies` leverages `dartFixupHook` to append `xdotool/lib` to `LD_LIBRARY_PATH` in the wrapper script, while also avoiding forcing the library to open immediately at startup (as explained in the hook itself):
```bash
# Add runtime library dependencies to the LD_LIBRARY_PATH.
# For some reason, the RUNPATH of the executable is not used to load dynamic
# libraries in dart:ffi with DynamicLibrary.open().
#
# This could alternatively be fixed with patchelf --add-needed, but this would cause all
# the libraries to be opened immediately, which is not what application authors expect.
```
### Verification

Package compiled and tested on `x86_64-linux` with a real remote session from an Android client over WireGuard (cursor movement and clicks verified; dragging uses the same code paths: `mouse_down` + `mouse_move_to` + `mouse_up`).

Resulting environment in the wrapper:
```
with fix:     LD_LIBRARY_PATH=/run/opengl-driver/lib:/nix/store/...-xdotool-4.20260303.1/lib
without fix:  LD_LIBRARY_PATH=/run/opengl-driver/lib
```
Agent logs before and after the change:
```
# before
INFO [libs/libxdo-sys-stub/src/lib.rs:254] libxdo-sys libxdo not found, xdo functions will be disabled
WARN [src/platform/linux.rs:296]           Failed to create xdo context, xdo functions will be disabled
WARN [libs/enigo/src/linux/xdo.rs:98]      Failed to create xdo context, xdo functions will be disabled

# after
INFO [libs/libxdo-sys-stub/src/lib.rs:114] libxdo-sys Loaded libxdo.so.4
INFO [src/platform/linux.rs:298]           xdo context created successfully
INFO [libs/enigo/src/linux/xdo.rs:100]     xdo context created successfully
INFO [libs/enigo/src/linux/xdo.rs:72]      X11 pointer has 10 buttons, side buttons supported
```
Output of `nixpkgs-review wip --staged` on master (`c2989daa`):
```
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
rustdesk
--------- Report for 'x86_64-linux' ---------
1 package built:
rustdesk-flutter
```
### Known limitations and related PRs

- **`--service` mode:** Running `rustdesk --service` launches `--server` with `sudo -u <user> $(current_exe)`, which resolves directly to `app/rustdesk/rustdesk` (bypassing the wrapper script) and clears `LD_LIBRARY_PATH`. To also cover `--service`, it would be necessary to run `patchelf --add-rpath "${lib.makeLibraryPath [ xdotool ]}" "$out/app/rustdesk/lib/librustdesk.so"` in `postFixup`. I kept this PR minimal by using `runtimeDependencies`.

 - **Related PRs:**
   - #567486: Fixes the same underlying issue for the `rustdesk` (Sciter) package (credit to @kanazawahere for identifying the cause).
   - #587741: Updates `rustdesk-flutter` from `1.5.0` to `1.5.3` (affects different lines; simple rebase).
   - #579827: Proposes removing the Sciter package and renaming `rustdesk-flutter` to `rustdesk`.

### Statement on the use of AI

The investigation into the cause of the issue was assisted by Claude Code (see the `Assisted-by:` tag in the commit message). This description was written by me in Italian and translated using a machine translator.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589424
base-commit: de9a3fd5f9de84fff32296f0e5cc094bcd3f3861
