From: "prasannavl" <prasannavl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway: base wrapper bypasses systemd user bus, spawns redundant dbus-daemon
Date: Tue, 21 Apr 2026 11:33:16 +0000
Message-ID: <512058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512058
X-GitHub-Login: prasannavl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs.sway` with default `wrapperFeatures.base = true` builds a wrapper that, when `DBUS_SESSION_BUS_ADDRESS` is unset, execs `dbus-run-session sway`. `dbus-run-session` unconditionally spawns `dbus-daemon` (reference impl) as a fresh session bus.

Modern NixOS systems already have a per-user bus at `$XDG_RUNTIME_DIR/bus`, activated by `systemd --user` via `dbus.socket`. The wrapper ignores it, creating a second bus for sway's descendants and splitting the session:

- Apps that read `DBUS_SESSION_BUS_ADDRESS` from their env → hit the wrapper-spawned `dbus-daemon`.
- Apps that default to `$XDG_RUNTIME_DIR/bus` → hit the system-provided user bus (often `dbus-broker` when `services.dbus.implementation = "broker"`).

Effect under `dbus-broker`: the broker user bus is bypassed for sway children, defeating `services.dbus.implementation = "broker"`. Even under the reference impl, two `dbus-daemon` processes end up running — wasteful.

### Current wrapper (pkgs/by-name/sw/sway/package.nix)

```sh
if [ "$DBUS_SESSION_BUS_ADDRESS" ]; then
  export DBUS_SESSION_BUS_ADDRESS
  exec sway "$@"
else
  exec dbus-run-session sway "$@"
fi
```

### Steps to reproduce

1. Enable `programs.sway.enable = true` with default `wrapperFeatures`.
2. Set `services.dbus.implementation = "broker"` (optional, makes the split obvious).
3. Launch `sway` from a TTY so no login manager pre-exports `DBUS_SESSION_BUS_ADDRESS`.
4. From inside the sway session: `echo \$DBUS_SESSION_BUS_ADDRESS` → wrapper-spawned socket, not `\$XDG_RUNTIME_DIR/bus`.
5. `ls -l \$XDG_RUNTIME_DIR/bus` → unused user bus socket owned by `systemd --user` / `dbus-broker`.
6. `pgrep -a dbus-daemon` → extra daemon running for the sway session despite broker being the configured user bus.

### Expected behavior

Prefer the systemd user bus when available; fall back to `dbus-run-session` only when there is no user bus.

### Suggested fix

```sh
if [ "$DBUS_SESSION_BUS_ADDRESS" ]; then
  export DBUS_SESSION_BUS_ADDRESS
  exec sway "$@"
elif [ -n "$XDG_RUNTIME_DIR" ] && [ -S "$XDG_RUNTIME_DIR/bus" ]; then
  export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
  exec sway "$@"
else
  exec dbus-run-session sway "$@"
fi
```

### Notes

- GDM/SDDM typically pre-export `DBUS_SESSION_BUS_ADDRESS` via pam_systemd + `systemctl --user import-environment`, which hides this bug for display-manager launches. TTY launches trip it reliably.
- `swayfx` inherits this wrapper via `sway.override`, so a single fix in `pkgs/by-name/sw/sway/package.nix` covers both.
- Observed on nixpkgs `master` (`67650575de1a`, 2026-04-21) and `nixos-25.11`.

PR with the fix: follow-up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512058
