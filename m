From: "vherrmann" <vherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/plymouth: not able to start display manager with boot.plymouth enabled
Date: Tue, 05 Aug 2025 15:33:54 +0000
Message-ID: <431207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431207
X-GitHub-Login: vherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

After the boot process (upon switching to nixpkgs 25.05) the display manager (it doesn't matter if its wayland or xorg) fails to start. This has happened for me for lightdm, gdm and sddm.

### Steps to reproduce

Set
``` nix
boot.plymouth = {
  enable = true;
  theme = "spinner";
};
```
in the config. Since there are probably lots of people who are using plymouth with 25.05 without problems, plymouth probably interacts badly with another option, but I can't be bothered to find it (I've already spend quite a lot of time trying to find the origin of this issue)

### Expected behaviour

Proper boot process

### Screenshots

_No response_

### Relevant log output

```console
Aug 05 17:20:12 ori systemd-logind[1567]: New session 1 of user gdm.
Aug 05 17:20:12 ori systemd[2136]: Queued start job for default target Main User Target.
Aug 05 17:20:12 ori systemd[2136]: Created slice User Application Slice.
Aug 05 17:20:12 ori systemd[2136]: Created slice User Core Session Slice.
Aug 05 17:20:12 ori systemd[2136]: Reached target Paths.
Aug 05 17:20:12 ori systemd[2136]: Reached target Timers.
Aug 05 17:20:12 ori systemd[2136]: Starting D-Bus User Message Bus Socket...
Aug 05 17:20:12 ori systemd[2136]: Listening on Socket for Lorri Daemon.
Aug 05 17:20:12 ori systemd[2136]: Listening on PipeWire PulseAudio.
Aug 05 17:20:12 ori systemd[2136]: Listening on PipeWire Multimedia System Sockets.
Aug 05 17:20:12 ori systemd[2136]: Listening on Podman API Socket.
Aug 05 17:20:12 ori systemd[2136]: Listening on Speech Dispatcher Socket.
Aug 05 17:20:12 ori systemd[2136]: Listening on D-Bus User Message Bus Socket.
Aug 05 17:20:12 ori systemd[2136]: Reached target Sockets.
Aug 05 17:20:12 ori systemd[2136]: Reached target Basic System.
Aug 05 17:20:12 ori systemd[1]: Started User Manager for UID 132.
Aug 05 17:20:12 ori systemd[2136]: Starting D-Bus User Message Bus...
Aug 05 17:20:12 ori systemd[2136]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
Aug 05 17:20:12 ori systemd[1]: Started Session c1 of User gdm.
Aug 05 17:20:12 ori systemd[2136]: Started D-Bus User Message Bus.
Aug 05 17:20:12 ori systemd[2136]: Reached target Main User Target.
Aug 05 17:20:12 ori systemd[2136]: Startup finished in 168ms.
Aug 05 17:20:12 ori /nix/store/k6alrqgjgwxykrjylzyzgc9xnyprszmc-gdm-48.0/libexec/gdm-wayland-session[2159]: No schemas installed
Aug 05 17:20:12 ori /nix/store/k6alrqgjgwxykrjylzyzgc9xnyprszmc-gdm-48.0/libexec/gdm-wayland-session[2157]: dbus-daemon[2157]: [session uid=132 pid=2157] Activating service name='org.freedesktop.systemd1' requested by ':1.2' (uid=132 pid=>
Aug 05 17:20:12 ori /nix/store/k6alrqgjgwxykrjylzyzgc9xnyprszmc-gdm-48.0/libexec/gdm-wayland-session[2157]: dbus-daemon[2157]: [session uid=132 pid=2157] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd>
Aug 05 17:20:12 ori gnome-session[2158]: gnome-session-binary[2158]: WARNING: Could not check if unit gnome-session-wayland@gnome-login.target is active: Error calling StartServiceByName for org.freedesktop.systemd1: Process org.freedeskt>
Aug 05 17:20:12 ori gnome-session-binary[2158]: WARNING: Could not check if unit gnome-session-wayland@gnome-login.target is active: Error calling StartServiceByName for org.freedesktop.systemd1: Process org.freedesktop.systemd1 exited wi>
Aug 05 17:20:12 ori gnome-session[2158]: gnome-session-binary[2158]: WARNING: Desktop file /nix/store/k6alrqgjgwxykrjylzyzgc9xnyprszmc-gdm-48.0/share/gdm/greeter/autostart/orca-autostart.desktop for application orca-autostart.desktop coul>
Aug 05 17:20:12 ori gnome-session-binary[2158]: WARNING: Desktop file /nix/store/k6alrqgjgwxykrjylzyzgc9xnyprszmc-gdm-48.0/share/gdm/greeter/autostart/orca-autostart.desktop for application orca-autostart.desktop could not be parsed or re>
Aug 05 17:20:12 ori .gnome-shell-wr[2167]: Running GNOME Shell (using mutter 48.3.1) as a Wayland display server
Aug 05 17:20:12 ori dbus-daemon[1511]: [system] Activating via systemd: service name='org.freedesktop.RealtimeKit1' unit='rtkit-daemon.service' requested by ':1.22' (uid=132 pid=2167 comm="/nix/store/rrj24x8ki7v3dfz3w6k9d6cqssngn4f0-gnome>
Aug 05 17:20:12 ori systemd[1]: Starting RealtimeKit Scheduling Policy Service...
Aug 05 17:20:12 ori .gnome-shell-wr[2167]: Failed to open gpu '/dev/dri/card1': GDBus.Error:System.Error.EBUSY: Device or resource busy
Aug 05 17:20:12 ori dbus-daemon[1511]: [system] Successfully activated service 'org.freedesktop.RealtimeKit1'
Aug 05 17:20:12 ori systemd[1]: Started RealtimeKit Scheduling Policy Service.
Aug 05 17:20:12 ori rtkit-daemon[2182]: Successfully made thread 2181 of process 2167 owned by '132' high priority at nice level -15.
Aug 05 17:20:12 ori .gnome-shell-wr[2167]: Thread 'KMS thread' will be using high priority scheduling
Aug 05 17:20:12 ori org.gnome.Shell.desktop[2167]: Failed to setup: No GPUs found
Aug 05 17:20:12 ori gnome-session[2158]: gnome-session-binary[2158]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Aug 05 17:20:12 ori gnome-session[2158]: gnome-session-binary[2158]: GLib-GIO-CRITICAL: g_settings_set_value: assertion 'G_IS_SETTINGS (settings)' failed
Aug 05 17:20:12 ori gnome-session-binary[2158]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Aug 05 17:20:12 ori gnome-session-binary[2158]: Unrecoverable failure in required component org.gnome.Shell.desktop
Aug 05 17:20:12 ori gnome-session-binary[2158]: GLib-GIO-CRITICAL: g_settings_set_value: assertion 'G_IS_SETTINGS (settings)' failed
Aug 05 17:20:12 ori gdm[2115]: Gdm: GdmDisplay: Session never registered, failing
Aug 05 17:20:12 ori systemd[1]: session-c1.scope: Deactivated successfully.
Aug 05 17:20:12 ori systemd[1]: session-c1.scope: Consumed 171ms CPU time, 255.5M memory peak, 461M read from disk.
Aug 05 17:20:12 ori systemd-logind[1567]: Session c1 logged out. Waiting for processes to exit.
Aug 05 17:20:12 ori systemd-logind[1567]: Removed session c1.
Aug 05 17:20:12 ori gdm[2115]: Gdm: Child process -2152 was already dead.
Aug 05 17:20:12 ori gdm[2115]: Gdm: GdmDisplay: Session never registered, failing
Aug 05 17:20:12 ori gdm[2115]: Gdm: Child process -2152 was already dead.
Aug 05 17:20:12 ori systemd-logind[1567]: New session c2 of user gdm.
Aug 05 17:20:12 ori systemd[1]: Finished Hold until boot process finishes up.
Aug 05 17:20:12 ori systemd[1]: Started Session c2 of User gdm.
Aug 05 17:20:12 ori gdm[2115]: Gdm: GdmSession: no session desktop files installed, aborting...
Aug 05 17:20:12 ri kernel: traps: gdm[2115] trap int3 ip:7f0da0156aea sp:7ffd306494f0 error:0 in libglib-2.0.so.0.8400.3[6caea,7f0da010d000+a5000]
Aug 05 17:20:12 ori systemd-coredump[2201]: Process 2115 (gdm) of user 0 terminated abnormally with signal 5/TRAP, processing...
Aug 05 17:20:12 ori systemd[1]: Created slice Slice /system/systemd-coredump.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250804.ce01dae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/5jrv34dcsm9zjl666ann69sw5k4rv30w-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431207
