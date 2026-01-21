From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/{gnome,plasma}: `xdg-desktop-portal` times out after switching between DEs
Date: Wed, 21 Jan 2026 00:28:43 +0000
Message-ID: <482133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482133
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When switching between Plasma and GNOME with the same user without rebooting, the XDG desktop portal takes ~a minute to actually start/time out, which introduces an initial lag of opening apps of about a minute on my machine.

### Steps to reproduce

1. Enable both Plasma and GNOME, and install Ghostty as a test subject
2. Sign into KDE or GNOME, and launch Ghostty
3. Sign out, and sign into the other
4. Launch Ghostty
5. Observe it not launch for up to a minute. On KDE, this will result in a notification at around the 10 second mark.

### Expected behaviour

For the portal to work correctly

### Screenshots

_No response_

### Relevant log output

```console
winter@winter-desktop ~> journalctl --user -b | rg xdg-desktop-portal
Jan 20 19:20:11 winter-desktop dbus-daemon[2291]: [session uid=1000 pid=2291] Activating via systemd: service name='org.freedesktop.portal.Desktop' unit='xdg-desktop-portal.service' requested by ':1.12' (uid=1000 pid=2369 comm="/nix/store/ln0pl4wsm0dx0ncbx8q3i32pmnpv0z7l-gjs-1.")
Jan 20 19:20:11 winter-desktop dbus-daemon[2291]: [session uid=1000 pid=2291] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.gnome' unit='xdg-desktop-portal-gnome.service' requested by ':1.43' (uid=1000 pid=2618 comm="/nix/store/slfhbw60dvv03rlcmr5r2kzhlnrbaxmv-xdg-de")
Jan 20 19:20:11 winter-desktop xdg-desktop-portal-gnome[2675]: Unknown key gtk-modules in /home/winter/.config/gtk-4.0/settings.ini
Jan 20 19:20:11 winter-desktop xdg-desktop-portal-gnome[2675]: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
Jan 20 19:20:11 winter-desktop dbus-daemon[2291]: [session uid=1000 pid=2291] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.gtk' unit='xdg-desktop-portal-gtk.service' requested by ':1.43' (uid=1000 pid=2618 comm="/nix/store/slfhbw60dvv03rlcmr5r2kzhlnrbaxmv-xdg-de")
Jan 20 19:20:49 winter-desktop dbus-daemon[2291]: [session uid=1000 pid=2291] Activating via systemd: service name='org.freedesktop.portal.Desktop' unit='xdg-desktop-portal.service' requested by ':1.101' (uid=1000 pid=4648 comm="/nix/store/wrlphy5pkrxm9lz54lblis89nrzyqy78-plasma")
Jan 20 19:20:49 winter-desktop dbus-daemon[2291]: [session uid=1000 pid=2291] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.gnome' unit='xdg-desktop-portal-gnome.service' requested by ':1.102' (uid=1000 pid=4652 comm="/nix/store/slfhbw60dvv03rlcmr5r2kzhlnrbaxmv-xdg-de")
Jan 20 19:20:49 winter-desktop systemd[2160]: xdg-desktop-portal-gnome.service: Job xdg-desktop-portal-gnome.service/start failed with result 'dependency'.
Jan 20 19:20:49 winter-desktop systemd[2160]: Requested transaction contradicts existing jobs: Transaction for dbus.service/stop is destructive (xdg-desktop-portal.service has 'start' job queued, but 'stop' is included in transaction).
Jan 20 19:20:49 winter-desktop gnome-session-ctl[4687]: Failed to restart DBus service: GDBus.Error:org.freedesktop.systemd1.TransactionIsDestructive: Transaction for dbus.service/stop is destructive (xdg-desktop-portal.service has 'start' job queued, but 'stop' is included in transaction).
Jan 20 19:21:39 winter-desktop /nix/store/slfhbw60dvv03rlcmr5r2kzhlnrbaxmv-xdg-desktop-portal-1.20.3/libexec/xdg-desktop-portal[4652]: Failed to create settings proxy: Error calling StartServiceByName for org.freedesktop.impl.portal.desktop.gnome: Timeout was reached
Jan 20 19:21:39 winter-desktop dbus-daemon[2291]: [session uid=1000 pid=2291] Activating via systemd: service name='org.freedesktop.impl.portal.desktop.gtk' unit='xdg-desktop-portal-gtk.service' requested by ':1.102' (uid=1000 pid=4652 comm="/nix/store/slfhbw60dvv03rlcmr5r2kzhlnrbaxmv-xdg-de")
Jan 20 19:22:04 winter-desktop /nix/store/slfhbw60dvv03rlcmr5r2kzhlnrbaxmv-xdg-desktop-portal-1.20.3/libexec/xdg-desktop-portal[4652]: Failed to create file chooser proxy: Error calling StartServiceByName for org.freedesktop.impl.portal.desktop.gnome: Timeout was reached
Jan 20 19:22:04 winter-desktop /nix/store/slfhbw60dvv03rlcmr5r2kzhlnrbaxmv-xdg-desktop-portal-1.20.3/libexec/xdg-desktop-portal[4652]: No skeleton to export
Jan 20 19:22:19 winter-desktop systemd[2160]: xdg-desktop-portal.service: start operation timed out. Terminating.
Jan 20 19:22:19 winter-desktop systemd[2160]: xdg-desktop-portal.service: Failed with result 'timeout'.
```

### Additional context

Strange thing: the above logs only mention the portal being started after I switched into Plasma, not in GNOME.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 26.05 (Yarara), 26.05pre928726.e4bae1bd10c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/winter/.config/nix/nix.conf:/home/winter/.config/kdedefaults/nix/nix.conf:/nix/store/1vfr0x6az7qkpvlim4p12jsaqxrpmmik-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/xsar59hcn60nxlfdj14jsjskfskfmscp-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/q5npvajpn57nim28rbjiy3jp2g64dkps-baloo-6.22.0/etc/xdg/nix/nix.conf:/home/winter/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/winter/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/winter/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/winter/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nscyf9cwhkzzczlhgm397nd240yfvgvs-lix-2.94.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@NixOS/freedesktop for XDG portal things
@NixOS/qt-kde for Plasma
@NixOS/gnome for GNOME

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482133
