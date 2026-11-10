From: "italopaesano" <italopaesano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk: add xdotool to rpath so mouse click injection works on X11
Date: Tue, 10 Nov 2026 13:44:23 +0000
Message-ID: <567486.c6768932635@nixpkgs.nixlore.dev>
In-Reply-To: <567486@nixpkgs.nixlore.dev>
References: <567486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567486#issuecomment-6768932635
X-GitHub-Login: italopaesano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Independent confirmation of this bug on a different machine, plus one thing I think
needs adding to the fix.

## Confirmed, with a before/after on the exact log line you quote

Same symptom, found from the other end (I debugged the symptom first and arrived at
`libxdo` only afterwards). On NixOS unstable `26.05.13627`, `rustdesk-flutter` 1.5.0,
x86_64-linux, two `rustdesk --server` agents on X11, clients were three Android phones
(one over mobile data):
```
# before
WARN [src/platform/linux.rs:296]       Failed to create xdo context, xdo functions will be disabled
WARN [libs/enigo/src/linux/xdo.rs:98]  Failed to create xdo context, xdo functions will be disabled
INFO [libs/libxdo-sys-stub/src/lib.rs:254] libxdo-sys libxdo not found, xdo functions will be disabled

# after making libxdo reachable
INFO [src/platform/linux.rs:298]       xdo context created successfully
INFO [libs/enigo/src/linux/xdo.rs:100] xdo context created successfully
INFO [libs/libxdo-sys-stub/src/lib.rs:114] libxdo-sys Loaded libxdo.so.3
```
Mouse input went from completely dead to fully working — clicks, right-click, dragging.

### Why the path is missing, verified on the built binary

In 1.5.0 the dependency is replaced workspace-wide, so nothing ever links `libxdo`:
```toml
# Cargo.toml
[patch.crates-io]
libxdo-sys = { path = "libs/libxdo-sys-stub" }
```
The stub `dlopen`s it at runtime, trying `libxdo.so.4`, `libxdo.so.3`, `libxdo.so`
(`LIB_NAMES` in `libs/libxdo-sys-stub/src/lib.rs`). With no `DT_NEEDED` entry, nothing
keeps the path in RUNPATH:
```
$ patchelf --print-needed .../app/rustdesk/rustdesk | wc -l
28                      # none of them is libxdo

$ patchelf --print-rpath .../app/rustdesk/rustdesk | tr ':' '\n'
...at-spi2-core/lib  ...cairo/lib  ...gdk-pixbuf/lib  ...glib/lib  ...gtk+3/lib
...harfbuzz/lib  ...pango/lib  $ORIGIN/lib  ...wayland/lib  ...glibc/lib  ...gcc-lib/lib
                        # no xdotool; $ORIGIN/lib holds only the Flutter plugins
```
And a direct `dlopen` with exactly the runtime `LD_LIBRARY_PATH` the wrapper produces:
```
libxdo.so.4   /run/opengl-driver/lib only: FAIL   + xdotool/lib: FAIL
libxdo.so.3   /run/opengl-driver/lib only: FAIL   + xdotool/lib: OK
libxdo.so     /run/opengl-driver/lib only: FAIL   + xdotool/lib: OK
```
(`.so.4` missing is harmless — the stub stops at the first name that loads.)

## `rustdesk-flutter` has the same bug, and this PR doesn't touch it

Both `pkgs/by-name/ru/rustdesk` and `pkgs/by-name/ru/rustdesk-flutter` are at 1.5.0 on
master today, and the `[patch.crates-io]` above is in the shared source tree — so both
builds go through `dlopen` and both fail the same way. My reproduction is on
`rustdesk-flutter`; the `patchelf --print-*` output above is from that binary.

That package has no `postFixup` to extend, but it already has a wrapper, so it is the
same size of change:
```nix
  extraWrapProgramArgs = ''
    --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath [ xdotool ]} \
    --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
  '';
```
`xdotool` is already in `buildInputs` there too (line 145), so this adds nothing to the
closure.

Worth noting alongside #579827, which proposes dropping `rustdesk` and renaming
`rustdesk-flutter` to `rustdesk`: if that lands first, a fix applied only to the Sciter
package disappears with it.

## Two small corrections to the description

**1. In 1.5.0 pointer movement is dead too, not just clicks.** All four mouse entry
points go exclusively through xdo — `libs/enigo/src/linux/nix_impl.rs`:
```rust
fn mouse_move_to(&mut self, x: i32, y: i32) {
    if self.is_x11 { self.xdo.mouse_move_to(x, y); }
fn mouse_move_relative(&mut self, x: i32, y: i32) {
    if self.is_x11 { self.xdo.mouse_move_relative(x, y); }
fn mouse_down(&mut self, button: MouseButton) -> crate::ResultType {
    if self.is_x11 { self.xdo.mouse_down(button) }
fn mouse_up(&mut self, button: MouseButton) {
    if self.is_x11 { self.xdo.mouse_up(button) }
```
The keyboard survives because it takes a different backend first — `tfc`
(The Fat Controller, XTEST), falling back to xdo only if that fails:
```rust
fn key_down(&mut self, key: Key) -> crate::ResultType {
    if self.is_x11 {
        let has_down = self.tfc_key_down_or_up(key, true, false);
        if !has_down { self.xdo.key_down(key) } else { Ok(()) }
```
What looks like a working pointer on a mobile client is the cursor the client draws
locally for touch feedback: nothing reaches the server. This cost me a day chasing a
clicks-only defect, so it may be worth stating — it makes the impact larger than
"clicks do nothing", and it is the reason the bug is hard to recognise. (I only checked
1.5.0; if an earlier version routed movement through XTEST, the original description was
right for it.)

**2. `LD_LIBRARY_PATH` does work when `--service` is not involved.** You are right that
`--service` re-execs via `sudo` and loses it. But a systemd unit that runs `--server`
directly as the target user keeps it, and that is what I used:
```nix
systemd.services.<agent>.environment.LD_LIBRARY_PATH = "${pkgs.xdotool}/lib";
```
This survives because the wrapper uses `makeWrapper --prefix` rather than `--set`, so a
value already in the environment is preserved and the driver link is prepended:
```
LD_LIBRARY_PATH=/run/opengl-driver/lib:/nix/store/...-xdotool-3.20211022.1/lib
```
That is only a workaround for people who hit this before the fix lands — I agree the
rpath change is the right fix, since it is immune to how the process is started.

## Metadata
```
nixos-version   26.05.13627.c56a87d8e41c
system          x86_64-linux
package         rustdesk-flutter 1.5.0 (src: refs/tags/1.5.0)
master checked  2026-11-10 — extraWrapProgramArgs still unpatched
```
---

## Disclosure

Added after the fact, with apologies for the omission: per the
[automation/AI policy], this comment was produced with Claude Code
(claude-opus-5). The investigation started from the symptom on my own machine
and every measurement quoted above was run there and checked against the
generated artefacts; I reviewed the content and am accountable for it. I should
have disclosed this when posting and overlooked the requirement for comments.

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
