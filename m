From: "chgardener" <chgardener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: root SSH activation fails the switch (exit 4) when the user bus is not up
Date: Mon, 30 Nov 2026 20:26:35 +0000
Message-ID: <595780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595780
X-GitHub-Login: chgardener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# GitHub issue draft — NixOS/nixpkgs

Title: switch-to-configuration-ng: root SSH activation fails the switch (exit 4) when the user bus is not up

---

### Nixpkgs version

- Unstable (26.11), rev 31ecbaca1bdefa45dffc409f0250bd8039ea0010

### Describe the bug

Activating a system over a root SSH connection (`nixos-rebuild switch --target-host root@host`, or deploy-rs with `sshUser = "root"`) ends with exit code 4 even though every system unit was activated and the new generation is running and set as the boot default:

```
reloading user units for root...
Error: Failed to open dbus connection
Caused by:
    Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
warning: user activation for root failed
```

`switch-to-configuration-ng` sets `exit_code = 4` for the failed per-user activation (`warning: user activation for {name} failed`), so `nixos-rebuild`/deploy-rs report a failed deploy although the system switch succeeded.

### Steps to reproduce

1. A host that is not logged in as root (no `/run/user/0`, no root user manager running).
2. From another machine: `nixos-rebuild switch --target-host root@host --flake .#host` (build locally, activate over a fresh root SSH connection), or `deploy .#host` with `sshUser = "root"`.
3. The SSH session causes logind to start the root user manager; activation reaches the per-user loop a moment later, before the manager has created `/run/user/0/bus`.

### Expected behaviour

Exit 0 when the system activation succeeded, i.e. wait for the user bus / retry the per-user activation, as the old Perl implementation effectively did (it ran the same logind loop but ignored the `system()` exit status). Failing the whole switch on a transient bus race is a behaviour change.

### Relevant log output

```
reloading user units for root...
Error: Failed to open dbus connection
Caused by:
    Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
warning: user activation for root failed
...
Command 'systemd-run ... switch-to-configuration switch' returned non-zero exit status 4.
```

### Additional context

- `/run/current-system` and `/nix/var/nix/profiles/system` both point at the new generation; `systemctl --failed` is empty and every restarted unit is active.
- Same family as #567313 (run0) and #447360 (root target-host); PR #575744 skips users whose manager is not running, which does not cover this case because the root manager is running, only its bus is late.
- Possible fix: in the per-user loop, wait for `/run/user/$uid/bus` (bounded retry) before spawning, and/or do not set `exit_code = 4` for a failed user activation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595780
