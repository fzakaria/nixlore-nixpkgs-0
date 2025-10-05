From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 06:42:07 +0000
Message-ID: <448617.c3368798360@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368798360
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some logs from my side (@thefossguy):
```
Oct 04 22:08:10 Ainz-NIX systemd[1]: Starting cosmic-greeter-daemon.service...
Oct 04 22:08:10 Ainz-NIX systemd[1]: Started cosmic-greeter-daemon.service.
Oct 04 22:08:16 Ainz-NIX greetd[2751]: pam_unix(greetd:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 04 22:08:16 Ainz-NIX systemd-logind[1409]: New session 1 of user cosmic-greeter.
Oct 04 22:08:16 Ainz-NIX (systemd)[2755]: pam_unix(systemd-user:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 04 22:08:16 Ainz-NIX systemd-logind[1409]: New session 2 of user cosmic-greeter.
Oct 04 22:08:16 Ainz-NIX systemd[1]: Started Session 1 of User cosmic-greeter.
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.283266Z ERROR cosmic_settings_config::shortcuts: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.283289Z ERROR cosmic_settings_config::shortcuts: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.283624Z ERROR cosmic_settings_config::shortcuts: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.339805Z  WARN smithay::backend::drm::device::fd: Unable to become drm master, assuming unprivileged mode
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: Unable to become drm master, assuming unprivileged mode
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.461564Z  WARN smithay::backend::drm::device::fd: Unable to become drm master, assuming unprivileged mode
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: Unable to become drm master, assuming unprivileged mode
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.518665Z  WARN cosmic_comp::backend::render::cursor: Unable to load xcursor, using fallback cursor err=NoDefaultCursor
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: Unable to load xcursor, using fallback cursor
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.577900Z  WARN cosmic_comp::backend::render::cursor: Unable to load xcursor, using fallback cursor err=NoDefaultCursor
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: Unable to load xcursor, using fallback cursor
Oct 04 22:08:16 Ainz-NIX cosmic-greeter[2792]: 2025-10-04T16:38:16.583450Z  WARN cosmic_comp::backend::render::cursor: Unable to load xcursor, using fallback cursor err=NoDefaultCursor
Oct 04 22:08:16 Ainz-NIX .cosmic-comp-wrapped[2792]: Unable to load xcursor, using fallback cursor
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/cosmic-greeter/.local/share/flatpak/exports/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/flatpak/exports/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/var/nix/profiles/default/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/run/current-system/sw/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/74lywxypq8jc8czwffhqwvlhrys3smh2-cosmic-comp-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/0hikb72pkvzx3xfl3pqvvwq6ai55bgs3-cosmic-greeter-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/cosmic-greeter/.local/share/flatpak/exports/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/flatpak/exports/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/var/nix/profiles/default/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/run/current-system/sw/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/74lywxypq8jc8czwffhqwvlhrys3smh2-cosmic-comp-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/0hikb72pkvzx3xfl3pqvvwq6ai55bgs3-cosmic-greeter-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:18 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 04 22:08:19 Ainz-NIX .cosmic-greeter-wrapped[2876]: failed to load keyboard layouts: No such file or directory (os error 2)
Oct 04 22:08:19 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 04 22:08:19 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTk
Oct 04 22:08:19 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 04 22:08:19 Ainz-NIX .cosmic-greeter-wrapped[2876]: upower error: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
Oct 04 22:08:19 Ainz-NIX .cosmic-greeter-wrapped[2876]: Randr error: could not exec `cosmic-randr`
Oct 04 22:08:19 Ainz-NIX .cosmic-greeter-wrapped[2876]: Randr error: could not exec `cosmic-randr`
Oct 04 22:08:20 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTk
Oct 04 22:08:20 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 04 22:08:20 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 04 22:08:22 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 04 22:08:22 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 04 22:08:22 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTk
Oct 04 22:08:26 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 04 22:08:26 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTk
Oct 04 22:08:26 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 04 22:08:34 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTk
Oct 04 22:08:34 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 04 22:08:34 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 04 22:08:50 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 04 22:08:50 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 04 22:08:50 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTk
Oct 04 22:09:22 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 04 22:09:22 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTk
Oct 04 22:09:22 Ainz-NIX .cosmic-greeter-wrapped[2876]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 04 22:09:29 Ainz-NIX greetd[2751]: pam_unix(greetd:session): session closed for user cosmic-greeter
Oct 04 22:09:39 Ainz-NIX (sd-pam)[2757]: pam_unix(systemd-user:session): session closed for user cosmic-greeter
Oct 04 22:29:22 Ainz-NIX systemd[1]: Stopping cosmic-greeter-daemon.service...
Oct 04 22:29:22 Ainz-NIX systemd[1]: cosmic-greeter-daemon.service: Deactivated successfully.
Oct 04 22:29:22 Ainz-NIX systemd[1]: Stopped cosmic-greeter-daemon.service.
Oct 04 22:29:22 Ainz-NIX systemd[1]: cosmic-greeter-daemon.service: Consumed 499ms CPU time, 261M memory peak, 98.1M read from disk.
Oct 05 11:56:13 Ainz-NIX systemd[1]: Starting cosmic-greeter-daemon.service...
Oct 05 11:56:13 Ainz-NIX systemd[1]: Started cosmic-greeter-daemon.service.
Oct 05 11:56:18 Ainz-NIX greetd[2899]: pam_unix(greetd:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 05 11:56:18 Ainz-NIX systemd-logind[1599]: New session 1 of user cosmic-greeter.
Oct 05 11:56:18 Ainz-NIX (systemd)[2905]: pam_unix(systemd-user:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 05 11:56:18 Ainz-NIX systemd-logind[1599]: New session 2 of user cosmic-greeter.
Oct 05 11:56:18 Ainz-NIX systemd[1]: Started Session 1 of User cosmic-greeter.
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.453103Z ERROR cosmic_settings_config::shortcuts: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.453127Z ERROR cosmic_settings_config::shortcuts: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.453491Z ERROR cosmic_settings_config::shortcuts: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.518632Z  WARN smithay::backend::drm::device::fd: Unable to become drm master, assuming unprivileged mode
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: Unable to become drm master, assuming unprivileged mode
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.638613Z  WARN smithay::backend::drm::device::fd: Unable to become drm master, assuming unprivileged mode
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: Unable to become drm master, assuming unprivileged mode
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.714066Z  WARN cosmic_comp::backend::render::cursor: Unable to load xcursor, using fallback cursor err=NoDefaultCursor
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: Unable to load xcursor, using fallback cursor
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.792358Z  WARN cosmic_comp::backend::render::cursor: Unable to load xcursor, using fallback cursor err=NoDefaultCursor
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: Unable to load xcursor, using fallback cursor
Oct 05 11:56:18 Ainz-NIX cosmic-greeter[2946]: 2025-10-05T06:26:18.798861Z  WARN cosmic_comp::backend::render::cursor: Unable to load xcursor, using fallback cursor err=NoDefaultCursor
Oct 05 11:56:18 Ainz-NIX .cosmic-comp-wrapped[2946]: Unable to load xcursor, using fallback cursor
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/cosmic-greeter/.local/share/flatpak/exports/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/flatpak/exports/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/var/nix/profiles/default/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/run/current-system/sw/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/74lywxypq8jc8czwffhqwvlhrys3smh2-cosmic-comp-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/0hikb72pkvzx3xfl3pqvvwq6ai55bgs3-cosmic-greeter-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/cosmic-greeter/.local/share/flatpak/exports/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/flatpak/exports/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/var/nix/profiles/default/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/run/current-system/sw/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/74lywxypq8jc8czwffhqwvlhrys3smh2-cosmic-comp-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/0hikb72pkvzx3xfl3pqvvwq6ai55bgs3-cosmic-greeter-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/yrrhd0p9c6zzyy9l6fydzm17c241fdzm-cosmic-settings-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to read session directory "/nix/store/dz35gkr5gg71s6wnj37z1hwn7f5dwx7f-cosmic-icons-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: failed to load keyboard layouts: No such file or directory (os error 2)
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTk
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: upower error: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: Randr error: could not exec `cosmic-randr`
Oct 05 11:56:21 Ainz-NIX .cosmic-greeter-wrapped[3034]: Randr error: could not exec `cosmic-randr`
Oct 05 11:56:22 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTk
Oct 05 11:56:22 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 05 11:56:22 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 05 11:56:24 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTheme.Dark
Oct 05 11:56:24 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTheme.Mode
Oct 05 11:56:24 Ainz-NIX .cosmic-greeter-wrapped[3034]: Failed to create watcher for com.system76.CosmicTk
Oct 05 11:56:26 Ainz-NIX greetd[2899]: pam_unix(greetd:session): session closed for user cosmic-greeter
Oct 05 11:56:37 Ainz-NIX (sd-pam)[2907]: pam_unix(systemd-user:session): session closed for user cosmic-greeter
Oct 05 12:00:04 Ainz-NIX systemd[1]: Starting cosmic-greeter-daemon.service...
Oct 05 12:00:04 Ainz-NIX systemd[1]: Started cosmic-greeter-daemon.service.
Oct 05 12:00:08 Ainz-NIX greetd[2953]: pam_unix(greetd:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 05 12:00:08 Ainz-NIX systemd-logind[1655]: New session 1 of user cosmic-greeter.
Oct 05 12:00:08 Ainz-NIX (systemd)[2959]: pam_unix(systemd-user:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 05 12:00:08 Ainz-NIX systemd-logind[1655]: New session 2 of user cosmic-greeter.
Oct 05 12:00:08 Ainz-NIX systemd[1]: Started Session 1 of User cosmic-greeter.
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: Unable to become drm master, assuming unprivileged mode
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: Unable to become drm master, assuming unprivileged mode
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: Unable to load xcursor, using fallback cursor
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: Unable to load xcursor, using fallback cursor
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: Error running kiosk child.
Oct 05 12:00:09 Ainz-NIX .cosmic-comp-wrapped[3001]: Unable to load xcursor, using fallback cursor
Oct 05 12:01:30 Ainz-NIX systemd[1]: Starting cosmic-greeter-daemon.service...
Oct 05 12:01:30 Ainz-NIX systemd[1]: Started cosmic-greeter-daemon.service.
Oct 05 12:01:35 Ainz-NIX greetd[2490]: pam_unix(greetd:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 05 12:01:35 Ainz-NIX systemd-logind[1227]: New session 1 of user cosmic-greeter.
Oct 05 12:01:35 Ainz-NIX (systemd)[2497]: pam_unix(systemd-user:session): session opened for user cosmic-greeter(uid=986) by (uid=0)
Oct 05 12:01:35 Ainz-NIX systemd-logind[1227]: New session 2 of user cosmic-greeter.
Oct 05 12:01:35 Ainz-NIX systemd[1]: Started Session 1 of User cosmic-greeter.
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: failed to read system shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: failed to read local shortcuts config 'system_actions': GetKey("system_actions", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: Unable to become drm master, assuming unprivileged mode
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: Unable to become drm master, assuming unprivileged mode
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: Unable to load xcursor, using fallback cursor
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: Unable to load xcursor, using fallback cursor
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: Error running kiosk child.
Oct 05 12:01:35 Ainz-NIX .cosmic-comp-wrapped[2537]: Unable to load xcursor, using fallback cursor
Oct 05 12:01:50 Ainz-NIX .cosmic-comp-wrapped[2537]: Failed to set xwayland primary output: The provided output wasn't known to Xwayland
```
