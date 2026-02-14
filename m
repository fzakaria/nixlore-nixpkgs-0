From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-remote-desktop: Not functioning
Date: Sat, 14 Feb 2026 10:47:30 +0000
Message-ID: <490350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490350
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

GNOME Remote Desktop currently does not work (in both modes, "attended" and "unattended"). Trying to enable it logs errors and the system service (which is running and enabled via NixOS module) doesn't log anything in its journal.

### Steps to reproduce

- Have GNOME installed and running on NixOS
- `services.gnome.gnome-remote-desktop.enable = true;`
- Try to connect to the machine using RDP -> not possible
- Try to toggle either of the modes in GNOME's Settings and notice errors in the user journal

### Expected behaviour

Both modes of GNOME Remote Desktop can be enabled, and if enabled be used to connect to the system via RDP

### Screenshots

_No response_

### Relevant log output

```console
# Trying to enable attended mode - journalctl --user -f
Feb 13 18:59:28 kirschbaum gnome-control-center[536433]: Failed to get service state GDBus.Error:org.freedesktop.DBus.Error.FileNotFound: No such file or directory
Feb 13 18:59:28 kirschbaum gnome-control-center[536433]: Failed to enable remote desktop service: Failed to start service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-remote-desktop.service not found.
Feb 13 18:59:28 kirschbaum gnome-control-center[536433]: Failed to enable remote desktop service: Failed to stop service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-remote-desktop.service not loaded.
Feb 13 18:59:28 kirschbaum gnome-control-center[536433]: Failed to enable remote desktop service: Failed to stop service: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-remote-desktop.service not loaded.

# Trying to enable unattended mode - journalctl --user -f
Feb 13 19:08:53 kirschbaum gnome-control-center[536433]: Failed to disable RDP server: GDBus.Error:org.freedesktop.DBus.Error.Failed: Failed disabling gnome-remote-desktop.service: Failed to execute child process “pkexec” (No such file or directory)
Feb 13 19:08:54 kirschbaum gnome-control-center[536433]: Failed to enable RDP server: GDBus.Error:org.freedesktop.DBus.Error.Failed: Failed enabling gnome-remote-desktop.service: Failed to execute child process “pkexec” (No such file or directory)

# journalctl -u gnome-remote-desktop
Feb 11 12:03:49 kirschbaum systemd[1]: Starting GNOME Remote Desktop...
Feb 11 12:03:49 kirschbaum gnome-remote-desktop-daemon[1570]: Init TPM credentials failed because Failed to initialize transmission interface context: tcti:IO failure, using GKeyFile as fallback
Feb 11 12:03:49 kirschbaum systemd[1]: Started GNOME Remote Desktop.

# systemctl status gnome-remote-desktop
● gnome-remote-desktop.service - GNOME Remote Desktop
     Loaded: loaded (/etc/systemd/system/gnome-remote-desktop.service; enabled; preset: ignored)
    Drop-In: /nix/store/af3kafxsz8lafpq92871jwh2aw3wxclc-system-units/gnome-remote-desktop.service.d
             └─overrides.conf
     Active: active (running) since Wed 2026-02-11 12:03:49 CET; 2 days ago
 Invocation: 67f00bfa99db42249440ef2eda146d10
   Main PID: 1570 (.gnome-remote-d)
         IP: 200B in, 280B out
         IO: 100.4M read, 5.9M written
      Tasks: 4 (limit: 76989)
     Memory: 10.3M (peak: 61M, swap: 5.9M, swap peak: 5.9M)
        CPU: 77ms
     CGroup: /system.slice/gnome-remote-desktop.service
             └─1570 /nix/store/04w946jzqd1s3bcj0iq3ads96nrg1gw3-gnome-remote-desktop-49.1/libexec/gnome-remote-desktop-daemon --system
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 25.11 (Xantusia), 25.11.20260131.41e216c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/sqnf0zd85zwg3rrxl5mqbdwj396qk5sy-source`


### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490350
