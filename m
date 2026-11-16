From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.dux-files: user service PATH hides session applications, so opening files fails
Date: Mon, 16 Nov 2026 05:47:04 +0000
Message-ID: <588906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588906
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`programs.dux-files.systemd.enable` starts dfiles as a user service and NixOS appends `systemd.defaultPath` via a drop-in. That replaces the user manager's `PATH` with coreutils/findutils/grep/sed/systemd only.

dfiles launches the default handler by `exec.LookPath` on the desktop entry's `Exec=` (usually a bare name like `mpv`). The lookup runs in the service, so every handler that lives in `/run/current-system/sw/bin` or a user profile is "not found". The UI shows **This item could not be handled**. The same file opens from Nautilus, which inherits the session `PATH`.

## How to reproduce

NixOS 26.11 (`26.11.20261115.47b71a0`), dux-files 2.1.2, niri. mpv is in `environment.systemPackages`. `video/mp4` defaults to `mpv.desktop` (`Exec=mpv %U`).

```nix
programs.dux-files = {
  enable = true;
  systemd.enable = true;
};
```

```
$ dfiles mime default video/mp4
mpv.desktop

$ dfiles ipc files.open paths=/tmp/example.mp4 paths=/tmp/example.mp4
ERROR  go: ipc error: exec: "mpv": executable file not found in $PATH
```

`systemctl --user show dfiles.service -p Environment` has `PATH` limited to the store paths of coreutils, findutils, gnugrep, gnused, and systemd. Neither `/run/current-system/sw/bin` nor `~/.nix-profile/bin` is on it. `command -v mpv` in a session shell resolves.

The upstream unit does not set `PATH`:

```
# …-dux-files-2.1.2/lib/systemd/user/dfiles.service
[Service]
Type=simple
ExecStart=…/bin/dfiles run --session --hidden --keep-running
```

`/etc/systemd/user/dfiles.service.d/overrides.conf` is the NixOS drop-in that adds `Environment=PATH=…`. It exists because `programs.dux-files` sets `wantedBy` on `systemd.user.services.dfiles` and `enableDefaultPath` defaults to true (`nixos/lib/systemd-lib.nix`, `stage2ServiceConfig`).

Same failure mode as the one already special-cased for niri and GNOME:

- `nixos/modules/programs/wayland/niri.nix` sets `enableDefaultPath = false` so the drop-in does not clobber the `PATH` niri-session imported, "breaking spawn actions that rely on it".
- `nixos/modules/services/desktop-managers/gnome.nix` does the same for `gnome-session-monitor`.

dfiles is the same kind of process: a session daemon whose job is to spawn other applications. `PassEnvironment=` does not help here, because the variable is set, just to the wrong value.

## Upstream

dfiles itself only searches its own `PATH` and does not fall back to the user manager environment. Filed as https://github.com/duxlabs-dev/dux-files/issues/103.

Even if upstream starts resolving handlers differently, the module should not hide `/run/current-system/sw` from a file manager. Thumbnails already showed a related symptom: `Process failed to start, likely because the binary could not be found. Command: QList("dfiles", "blur", "check")`.

## Expected

`systemd.user.services.dfiles.enableDefaultPath = false`, matching niri and `gnome-session-monitor`, so the service keeps the user manager `PATH` (session import plus `~/.nix-profile/bin`). Opening a file then finds `mpv`, `vlc`, and any other relative `Exec=`.

A `path = [ pkgs.mpv ]` style list cannot fix this: handlers come from mimeapps and user desktop files, not from what the module predicted.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588906
