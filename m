From: "thesecretlifeofabunny" <thesecretlifeofabunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sat, 04 Oct 2025 20:25:36 +0000
Message-ID: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617
X-GitHub-Login: thesecretlifeofabunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I noticed on a new generation that my boot was not working. Noticed it was just getting stuck on a flashing underscore after decrypting my luks encryption.

Using and older generation or removing the cosmic-greeter line fixed my boot on new generations.

There is also an open issue on the Pop_OS Cosmic Greeter https://github.com/pop-os/cosmic-greeter/issues/310, not sure if cosmic-greeter or nix related issue so I thought to open this as well.

Here is my configuration if it helps https://github.com/thesecretlifeofabunny/NixOS-Desktop/blob/main/configuration.nix

### Steps to reproduce

In configuration.nix set "services.displayManager.cosmic-greeter.enable = true;" on unstable branch.

Upgrade to latest generation, and try to boot. Boot will not work.

### Expected behaviour

The system should be able to boot with cosmic-greeter enabled as a display manager

### Screenshots

_No response_

### Relevant log output

```console
Oct 03 18:48:07 nixos systemd[2199]: Created slice User Application Slice.
Oct 03 18:48:07 nixos systemd[2199]: Queued start job for default target Main User Target.
Oct 03 18:48:06 nixos systemd-logind[1707]: New session 5 of user stitch.
Oct 03 18:48:06 nixos (systemd)[2199]: pam_unix(systemd-user:session): session opened for user stitch(uid=1000) by (uid=0)
Oct 03 18:48:06 nixos systemd[1]: Starting User Manager for UID 1000...
Oct 03 18:48:06 nixos systemd[1]: Finished User Runtime Directory /run/user/1000.
Oct 03 18:48:06 nixos systemd-logind[1707]: Removed session 3.
Oct 03 18:48:06 nixos systemd[1]: session-3.scope: Consumed 997ms CPU time, 267.2M memory peak, 275.5M read from disk.
Oct 03 18:48:06 nixos systemd[1]: session-3.scope: Deactivated successfully.
Oct 03 18:48:06 nixos systemd-logind[1707]: New session 4 of user stitch.
Oct 03 18:48:06 nixos systemd[1]: Starting User Runtime Directory /run/user/1000...
Oct 03 18:48:06 nixos systemd[1]: Created slice Slice /user/1000.
Oct 03 18:48:06 nixos greetd[2091]: pam_unix(greetd:session): session opened for user stitch(uid=1000) by (uid=0)
Oct 03 18:48:06 nixos systemd-logind[1707]: Session 3 logged out. Waiting for processes to exit.
Oct 03 18:48:06 nixos greetd[2017]: pam_unix(greetd:session): session closed for user cosmic-greeter
Oct 03 18:48:06 nixos greetd[2091]: gkr-pam: stashed password to try later in open session
Oct 03 18:48:06 nixos greetd[2091]: gkr-pam: unable to locate daemon control file
Oct 03 18:48:04 nixos cosmic-greeter[2046]: [2025-10-04T01:48:04Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 03 18:48:04 nixos cosmic-greeter[2046]: [2025-10-04T01:48:04Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 03 18:48:04 nixos cosmic-greeter[2046]: [2025-10-04T01:48:04Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTk
Oct 03 18:48:02 nixos systemd[1]: NetworkManager-dispatcher.service: Consumed 18ms CPU time, 14.2M memory peak, 17.1M read from disk.
Oct 03 18:48:02 nixos systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
Oct 03 18:47:56 nixos cosmic-greeter[2046]: [2025-10-04T01:47:56Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTk
Oct 03 18:47:56 nixos cosmic-greeter[2046]: [2025-10-04T01:47:56Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 03 18:47:56 nixos cosmic-greeter[2046]: [2025-10-04T01:47:56Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 03 18:47:52 nixos systemd[1]: systemd-rfkill.service: Deactivated successfully.
Oct 03 18:47:52 nixos systemd[1]: Reached target User and Group Name Lookups.
Oct 03 18:47:52 nixos systemd[1]: Reached target Host and Network Name Lookups.
Oct 03 18:47:52 nixos systemd[1]: Started Name Service Cache Daemon (nsncd).
Oct 03 18:47:52 nixos nsncd[2134]: Oct 04 01:47:52.558 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
Oct 03 18:47:52 nixos systemd[1]: Starting Name Service Cache Daemon (nsncd)...
Oct 03 18:47:52 nixos systemd[1]: Stopped Name Service Cache Daemon (nsncd).
Oct 03 18:47:52 nixos systemd[1]: nscd.service: Deactivated successfully.
Oct 03 18:47:52 nixos systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
Oct 03 18:47:52 nixos systemd[1]: Stopping User and Group Name Lookups...
Oct 03 18:47:52 nixos systemd[1]: Stopped target User and Group Name Lookups.
Oct 03 18:47:52 nixos systemd[1]: Stopping Host and Network Name Lookups...
Oct 03 18:47:52 nixos systemd[1]: Stopped target Host and Network Name Lookups.
Oct 03 18:47:52 nixos dbus-daemon[1684]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not found.
Oct 03 18:47:52 nixos dbus-daemon[1684]: [system] Activating via systemd: service name='org.freedesktop.resolve1' unit='dbus-org.freedesktop.resolve1.service' requested by ':1.6' (uid=0 pid=1829 comm="/nix/store/rgfdj04cvfs8css4mmq6zlsbd0nnxzz0-networ")
Oct 03 18:47:52 nixos cosmic-greeter[2046]: [2025-10-04T01:47:52Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTk
Oct 03 18:47:52 nixos cosmic-greeter[2046]: [2025-10-04T01:47:52Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 03 18:47:52 nixos cosmic-greeter[2046]: [2025-10-04T01:47:52Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 03 18:47:50 nixos systemd[1909]: Reached target Sound Card.
Oct 03 18:47:50 nixos kernel: usbcore: registered new interface driver snd-usb-audio
Oct 03 18:47:50 nixos kernel: NET: Registered PF_PACKET protocol family
Oct 03 18:47:50 nixos kernel: r8169 0000:0a:00.0 enp10s0: Link is Up - 1Gbps/Full - flow control rx/tx
Oct 03 18:47:50 nixos cosmic-greeter[2046]: [2025-10-04T01:47:50Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 03 18:47:50 nixos cosmic-greeter[2046]: [2025-10-04T01:47:50Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTk
Oct 03 18:47:50 nixos cosmic-greeter[2046]: [2025-10-04T01:47:50Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 03 18:47:49 nixos dbus-daemon[1684]: [system] Successfully activated service 'org.freedesktop.timedate1'
Oct 03 18:47:49 nixos systemd[1]: Started Time & Date Service.
Oct 03 18:47:49 nixos systemd-timesyncd[1360]: Network configuration changed, trying to establish connection.
Oct 03 18:47:49 nixos systemd[1]: Starting Time & Date Service...
Oct 03 18:47:49 nixos dbus-daemon[1684]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.24' (uid=998 pid=2046 comm="/nix/store/59q6f20i6rrdlz866djqg6130hnzqvm2-cosmic")
Oct 03 18:47:49 nixos cosmic-greeter[2046]: [2025-10-04T01:47:49Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 03 18:47:49 nixos cosmic-greeter[2046]: [2025-10-04T01:47:49Z WARN  cosmic_greeter::upower] upower error: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
Oct 03 18:47:49 nixos cosmic-greeter[2046]: [2025-10-04T01:47:49Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 03 18:47:49 nixos cosmic-greeter[2046]: [2025-10-04T01:47:49Z ERROR cosmic_config::dbus] Failed to create watcher for com.system76.CosmicTk
Oct 03 18:47:49 nixos systemd[1909]: Started D-Bus User Message Bus.
Oct 03 18:47:49 nixos systemd[1909]: Starting D-Bus User Message Bus...
Oct 03 18:47:49 nixos systemd[1909]: Created slice User Core Session Slice.
Oct 03 18:47:49 nixos .cosmic-comp-wrapped[2025]: Unable to load xcursor, using fallback cursor
Oct 03 18:47:49 nixos cosmic-greeter[2025]: 2025-10-04T01:47:49.050045Z  WARN cosmic_comp::backend::render::cursor: Unable to load xcursor, using fallback cursor err=NoDefaultCursor
Oct 03 18:47:49 nixos cosmic-greeter[2046]: [2025-10-04T01:47:49Z WARN  cosmic_greeter::greeter] failed to load keyboard layouts: No such file or directory (os error 2)
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/rscmffci9m4kaiwjw71i49ycdd8gg539-cosmic-icons-1.0.0-alpha.7/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or dire>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/7flz7nphn60r6n3rf4ylmkl4f2rgxbfq-cosmic-settings-1.0.0-alpha.7/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or d>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/59q6f20i6rrdlz866djqg6130hnzqvm2-cosmic-greeter-1.0.0-alpha.7/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or di>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/rscmffci9m4kaiwjw71i49ycdd8gg539-cosmic-icons-1.0.0-alpha.7/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or dire>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/7flz7nphn60r6n3rf4ylmkl4f2rgxbfq-cosmic-settings-1.0.0-alpha.7/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or d>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/dz7azscwh5dsjb7za01smqdh65lj2hjz-cosmic-comp-1.0.0-alpha.7/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or direc>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/run/current-system/sw/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/var/nix/profiles/default/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/rscmffci9m4kaiwjw71i49ycdd8gg539-cosmic-icons-1.0.0-alpha.7/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file >
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/7flz7nphn60r6n3rf4ylmkl4f2rgxbfq-cosmic-settings-1.0.0-alpha.7/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such fi>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/59q6f20i6rrdlz866djqg6130hnzqvm2-cosmic-greeter-1.0.0-alpha.7/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such fil>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/rscmffci9m4kaiwjw71i49ycdd8gg539-cosmic-icons-1.0.0-alpha.7/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file >
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/7flz7nphn60r6n3rf4ylmkl4f2rgxbfq-cosmic-settings-1.0.0-alpha.7/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such fi>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/store/dz7azscwh5dsjb7za01smqdh65lj2hjz-cosmic-comp-1.0.0-alpha.7/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file o>
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/run/current-system/sw/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/var/nix/profiles/default/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos cosmic-greeter[2046]: [2025-10-04T01:47:48Z WARN  cosmic_greeter::greeter] failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: Unable to become drm master, assuming unprivileged mode
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.966106Z  WARN smithay::backend::drm::device::fd: Unable to become drm master, assuming unprivileged mode
Oct 03 18:47:48 nixos cosmic-greeter-daemon[1683]: [2025-10-04T01:47:48Z ERROR cosmic_greeter_daemon] errors loading cosmic-comp config: [RonSpanned(SpannedError { code: ExpectedBoolean, position: Position { line: 1, col: 1 } })]
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: Unable to become drm master, assuming unprivileged mode
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.863785Z  WARN smithay::backend::drm::device::fd: Unable to become drm master, assuming unprivileged mode
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: Failed to start Xwayland.
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.860900Z ERROR cosmic_comp::xwayland: Failed to start Xwayland. err=Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: tiling exceptions custom config error: GetKey("tiling_exception_custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.837399Z ERROR cosmic_settings_config::window_rules: tiling exceptions custom config error: GetKey("tiling_exception_custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.837321Z ERROR cosmic_settings_config::shortcuts: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: Key-Binding 'Comma' only matched case insensitive for "comma"
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.837289Z  WARN cosmic_settings_config::shortcuts::sym: Key-Binding 'Comma' only matched case insensitive for "comma"
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: Key-Binding 'Period' only matched case insensitive for "period"
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.837282Z  WARN cosmic_settings_config::shortcuts::sym: Key-Binding 'Period' only matched case insensitive for "period"
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos .cosmic-comp-wrapped[2025]: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.837160Z ERROR cosmic_settings_config::shortcuts: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos cosmic-greeter[2025]: 2025-10-04T01:47:48.837139Z ERROR cosmic_settings_config::shortcuts: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 03 18:47:48 nixos greetd[2017]: gkr-pam: gnome-keyring-daemon started properly
Oct 03 18:47:48 nixos systemd-logind[1707]: Removed session 1.
Oct 03 18:47:48 nixos systemd[1]: session-1.scope: Consumed 39ms CPU time, 79.3M memory peak, 107.5M read from disk.
```

### Additional context

_No response_

### System metadata

[stitch@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11pre870157.7df7ff7d8e00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vwdg21k539naizckqv8z49psbzvz3b8p-nixos/nixos`

### Notify maintainers

@a-kenji @ahoneybun @drakon64 @griffi-gh @HeitorAugustoLN @nyabinary @Pandapip1 @alyssais @thefossguy @michaelBelsanti

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448617
