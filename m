From: "LeonarddeR" <LeonarddeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/avahi-daemon: sandboxing breaks avahi's stale PID file recovery; one unclean stop makes every later start fail
Date: Thu, 20 Aug 2026 10:17:43 +0000
Message-ID: <554650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554650
X-GitHub-Login: LeonarddeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


# Describe the bug

The avahi-daemon unit runs with `CapabilityBoundingSet=CAP_SYS_CHROOT CAP_SETUID CAP_SETGID` since the sandboxing added in #348406. This breaks avahi's built-in recovery from a stale PID file, and the failure is permanent: after one unclean stop, every start attempt fails until someone deletes `/run/avahi-daemon/pid` by hand.

The mechanism:

1. `avahi-daemon` starts as root and drops privileges to the `avahi` user itself (the unit sets no `User=`). Its runtime directory `/run/avahi-daemon` is owned `avahi:avahi` with mode 0755. The PID file is created after the privilege drop, by the `avahi` user, which owns the directory — that works.
2. avahi does not always remove its PID file when it stops. Any unclean exit leaves the file behind. In my case the old instance died when `dbus-broker` was reloaded during a `nixos-rebuild switch`; a crash, an OOM kill, or SIGKILL does the same. (Debian documented the PID file surviving a stop years ago: https://bugs.debian.org/876342.)
3. On the next start, avahi finds the stale file, sees the recorded process is dead, and tries to delete the file. This cleanup runs **before** the privilege drop, as root. Root without `CAP_DAC_OVERRIDE` has no write access to a directory owned by `avahi` with mode 0755, so the `unlink()` fails with `EACCES`. libdaemon ignores the return value of `daemon_pid_file_remove()`, so nothing is logged.
4. avahi then drops privileges and tries to create its own PID file with `O_CREAT|O_EXCL`. The stale file is still there, so this fails with `EEXIST`, and the daemon exits.

Journal of a failing start:

```
systemd[1]: Starting Avahi mDNS/DNS-SD Stack...
avahi-daemon[54949]: Process 581 died: No such process; trying to remove PID file. (/run/avahi-daemon//pid)
avahi-daemon[54949]: Found user 'avahi' (UID 999) and group 'avahi' (GID 999).
avahi-daemon[54949]: Successfully dropped root privileges.
avahi-daemon[54949]: open(/run/avahi-daemon//pid): File exists
avahi-daemon[54949]: Failed to create PID file: File exists
systemd[1]: avahi-daemon.service: Main process exited, code=exited, status=255/EXCEPTION
systemd[1]: Failed to start Avahi mDNS/DNS-SD Stack.
```

The comment in the module points at avahi's own `caps.c` as the source of the capability list. That list describes the capabilities avahi keeps at **runtime**; it does not cover what the startup code needs while still root. Upstream avahi expects the pre-drop root phase to be able to delete a stale PID file.

A knock-on failure: openresolv's avahi hook (`libexec/resolvconf/libc.d/avahi-daemon`) sends a signal to the PID from the same stale file, gets "No such process", and fails `resolvconf.service` with it, so a single stale PID file takes down two units.

# Steps to reproduce

On any NixOS system with `services.avahi.enable = true`:

```
# leave a stale PID file behind by killing avahi uncleanly
kill -9 $(cat /run/avahi-daemon/pid)

# this now fails, and keeps failing on every retry
systemctl start avahi-daemon
```

Deleting `/run/avahi-daemon/pid` as real root (outside the unit's sandbox) and starting again succeeds, which confirms the stale file is the only blocker.

# Expected behavior

A start with a stale PID file present should succeed: avahi detects that the recorded process is dead and is designed to clean the file up itself. The sandbox should not silently disable that recovery path.

# Possible fixes

Either restores the recovery path; I have verified the second one:

- Add `CAP_DAC_OVERRIDE` to `CapabilityBoundingSet`, so the pre-drop root phase can delete the stale file the way upstream avahi expects.
- Have the unit delete the stale file before each start, outside the sandbox:

  ```nix
  systemd.services.avahi-daemon.serviceConfig.ExecStartPre =
    "+${pkgs.coreutils}/bin/rm -f /run/avahi-daemon/pid";
  ```

  The `+` prefix runs the command with full privileges and without the namespacing, so the deletion works regardless of the capability set. Deployed and verified: the kill-then-start reproduction above now recovers cleanly.

# Related

- #348406 introduced the sandboxing (October 2024).
- #539763 is a different avahi-vs-confinement failure (immutable `/etc`), same theme: avahi wants to create paths the sandbox denies.

# Metadata

- NixOS 26.05 (nixpkgs 597283ad8aa0, `26.05.20260724.597283a`), aarch64-linux (Raspberry Pi 5)
- avahi 0.8, systemd 260.2

# Notify maintainers

@mweinelt (author of #348406)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554650
