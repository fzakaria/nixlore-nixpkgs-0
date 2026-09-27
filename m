From: "kanazawahere" <kanazawahere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustdesk: add xdotool to rpath so mouse click injection works on X11
Date: Sun, 27 Sep 2026 13:08:44 +0000
Message-ID: <567486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567486
X-GitHub-Login: kanazawahere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`buildInputs` already links `xdotool` (for `libxdo`, used by the `enigo` crate to inject mouse clicks
on Linux/X11 — see `libs/enigo/src/linux/xdo.rs` in upstream `rustdesk/rustdesk`), but `postFixup`
only patches rpath for `libayatana-appindicator`. The built binary never actually finds `libxdo.so`
at runtime, so mouse click injection silently does nothing.

**Symptom:** RustDesk connects fine, remote mouse *move* works (uses a separate XTest code path),
but *click* does nothing. The only trace is a one-time startup log line that's easy to miss:
```
WARN [libs/enigo/src/linux/xdo.rs:98] Failed to create xdo context, xdo functions will be disabled
```
Setting `LD_LIBRARY_PATH` on the systemd service does **not** fix this: RustDesk's `--service`
process re-execs itself via `sudo -u <user> ...` to drop privileges for the actual `--server`
process, and `sudo` strips `LD_LIBRARY_PATH` by default (hardening against library-injection
privilege escalation) even with `-E`. Patching the rpath at build time is unaffected by that and is
the correct fix — it's exactly the same mechanism already used one line above for
`libayatana-appindicator`.

## Verification

Built a local override that copies the derivation output and runs
`patchelf --add-rpath "${xdotool}/lib" ...` on the binary, then confirmed with live X11 event
capture (`xinput test-xi2`) that `RawButtonPress`/`RawButtonRelease` events — completely absent
before the patch, across multiple real connection attempts — now arrive correctly from a real
RustDesk mobile-client connection after the fix, on a fresh NixOS install (not just `nixos-rebuild
switch`, so not a stale-state artifact).

## Test plan

- [x] `nix build .#rustdesk` (unaffected file otherwise, single-line rpath addition)
- [x] Confirmed via `patchelf --print-rpath` that `xdotool`'s lib dir is now present
- [x] Confirmed via `xinput test-xi2` that real mouse-click events from a connected RustDesk client
      now reach the X server (previously: zero events, for both this build and one lacking the
      binary/dbus fixes entirely)

https://claude.ai/code/session_01LpvgLULbRzHLihL2JjUv97

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567486
base-commit: 675e21e47f22a39b8ae4ae06fb24a61a96b4b7b8
