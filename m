From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-greeter: add cosmic-randr to PATH; nixos/cosmic-greeter: install cosmic-comp by default
Date: Mon, 06 Oct 2025 17:24:03 +0000
Message-ID: <448844.c3372961044@nixpkgs.nixlore.dev>
In-Reply-To: <448844@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844#issuecomment-3372961044
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`journalctl -b | grep cosmic`:
```
❯ journalctl -b | grep cosmic
out 06 11:20:34 axolotl initrd-nixos-activation-start[555]: reviving group 'cosmic-greeter' with GID 998
out 06 11:20:34 axolotl initrd-nixos-activation-start[555]: reviving user 'cosmic-greeter' with UID 998
out 06 11:20:40 axolotl systemd[1]: Starting cosmic-greeter-daemon.service...
out 06 11:20:40 axolotl systemd[1]: Started cosmic-greeter-daemon.service.
out 06 11:20:44 axolotl hm-activate-heitor[1441]: Error writing com.system76.CosmicPanel.Dock/v1/plugins_wings: Failed to write configuration to /home/heitor/.config/cosmic/com.system76.CosmicPanel.Dock/v1/plugins_wings: Permission denied (os error 13) at path "/home/heitor/.config/cosmic/com.system76.CosmicPanel.Dock/v1/.atomicwriteBMgKQR"
out 06 11:20:44 axolotl hm-activate-heitor[1441]: Error writing com.system76.CosmicPanel.Dock/v1/anchor_gap: Failed to write configuration to /home/heitor/.config/cosmic/com.system76.CosmicPanel.Dock/v1/anchor_gap: Permission denied (os error 13) at path "/home/heitor/.config/cosmic/com.system76.CosmicPanel.Dock/v1/.atomicwriteSycLEY"
out 06 11:20:44 axolotl hm-activate-heitor[1441]: Error writing com.system76.CosmicPanel.Panel/v1/anchor_gap: Failed to write configuration to /home/heitor/.config/cosmic/com.system76.CosmicPanel.Panel/v1/anchor_gap: Permission denied (os error 13) at path "/home/heitor/.config/cosmic/com.system76.CosmicPanel.Panel/v1/.atomicwriteEhoftj"
out 06 11:20:44 axolotl hm-activate-heitor[1441]: Error writing com.system76.CosmicPanel.Panel/v1/plugins_wings: Failed to write configuration to /home/heitor/.config/cosmic/com.system76.CosmicPanel.Panel/v1/plugins_wings: Permission denied (os error 13) at path "/home/heitor/.config/cosmic/com.system76.CosmicPanel.Panel/v1/.atomicwriteLOPx05"
out 06 11:20:50 axolotl greetd[1727]: pam_unix(greetd:session): session opened for user cosmic-greeter(uid=998) by (uid=0)
out 06 11:20:50 axolotl systemd-logind[1022]: New session 1 of user cosmic-greeter.
out 06 11:20:50 axolotl (systemd)[1731]: pam_unix(systemd-user:session): session opened for user cosmic-greeter(uid=998) by (uid=0)
out 06 11:20:50 axolotl systemd-logind[1022]: New session 2 of user cosmic-greeter.
out 06 14:20:50 axolotl systemd[1]: Started Session 1 of User cosmic-greeter.
out 06 14:20:50 axolotl .cosmic-comp-wrapped[1757]: shortcuts custom config error: GetKey("custom", Os { code: 2, kind: NotFound, message: "No such file or directory" })
out 06 14:20:50 axolotl .cosmic-comp-wrapped[1757]: Unable to become drm master, assuming unprivileged mode
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/nlgnvqxhipcvq8ayfvshcasv2h5pxadg-gnome-mimeapps/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/cosmic-greeter/.local/share/flatpak/exports/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/flatpak/exports/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/var/nix/profiles/default/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: session COSMIC overwrote old command (["/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin/env", "XDG_SESSION_TYPE=wayland", "XDG_CURRENT_DESKTOP=COSMIC", "XDG_SESSION_DESKTOP=COSMIC", "/nix/store/6bcflx0xkwv07hxlwf2v0f6v2sq32msa-cosmic-session-1.0.0-beta.1.1/bin/start-cosmic"], ["XDG_SESSION_TYPE=wayland", "XDG_CURRENT_DESKTOP=COSMIC", "XDG_SESSION_DESKTOP=COSMIC"])
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qd8q4fa5y5xv5pvc50bpqf54l4q3h7p1-gnome-shell-48.4/share/gsettings-schemas/gnome-shell-48.4/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/v5ppgpwjqy0qn5l8q49n2xp6r2ld9l90-cosmic-greeter-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qr08r0l7cax5cpx22h7ycrd4v0r8m7vz-cosmic-settings-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/5dmnzjv17d58yh94acpybrhihsg215xs-cosmic-icons-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/8ipiwhqpg3j8b82agmn6qmnjxci2a73q-cosmic-comp-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qr08r0l7cax5cpx22h7ycrd4v0r8m7vz-cosmic-settings-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/5dmnzjv17d58yh94acpybrhihsg215xs-cosmic-icons-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/v5ppgpwjqy0qn5l8q49n2xp6r2ld9l90-cosmic-greeter-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qr08r0l7cax5cpx22h7ycrd4v0r8m7vz-cosmic-settings-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/5dmnzjv17d58yh94acpybrhihsg215xs-cosmic-icons-1.0.0-beta.1.1/share/wayland-sessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/nlgnvqxhipcvq8ayfvshcasv2h5pxadg-gnome-mimeapps/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: session GNOME overwrote old command (["/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin/env", "XDG_SESSION_TYPE=wayland", "XDG_CURRENT_DESKTOP=GNOME", "XDG_SESSION_DESKTOP=GNOME", "/nix/store/jjwpmydxckzsfzk7h4l25q6kbsbzpdd8-gnome-session-48.0/bin/gnome-session"], ["XDG_SESSION_TYPE=wayland", "XDG_CURRENT_DESKTOP=GNOME", "XDG_SESSION_DESKTOP=GNOME"])
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/cosmic-greeter/.local/share/flatpak/exports/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/flatpak/exports/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/cosmic-greeter/.nix-profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/var/lib/cosmic-greeter/.local/state/nix/profile/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/etc/profiles/per-user/cosmic-greeter/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/var/nix/profiles/default/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/run/current-system/sw/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qd8q4fa5y5xv5pvc50bpqf54l4q3h7p1-gnome-shell-48.4/share/gsettings-schemas/gnome-shell-48.4/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/v5ppgpwjqy0qn5l8q49n2xp6r2ld9l90-cosmic-greeter-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qr08r0l7cax5cpx22h7ycrd4v0r8m7vz-cosmic-settings-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/5dmnzjv17d58yh94acpybrhihsg215xs-cosmic-icons-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/8ipiwhqpg3j8b82agmn6qmnjxci2a73q-cosmic-comp-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qr08r0l7cax5cpx22h7ycrd4v0r8m7vz-cosmic-settings-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/5dmnzjv17d58yh94acpybrhihsg215xs-cosmic-icons-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/v5ppgpwjqy0qn5l8q49n2xp6r2ld9l90-cosmic-greeter-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/qr08r0l7cax5cpx22h7ycrd4v0r8m7vz-cosmic-settings-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:52 axolotl .cosmic-greeter-wrapped[1823]: failed to read session directory "/nix/store/5dmnzjv17d58yh94acpybrhihsg215xs-cosmic-icons-1.0.0-beta.1.1/share/xsessions": Os { code: 2, kind: NotFound, message: "No such file or directory" }
out 06 14:20:54 axolotl dbus-daemon[987]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service' requested by ':1.21' (uid=998 pid=1823 comm="cosmic-greeter")
out 06 14:20:54 axolotl dbus-daemon[987]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.23' (uid=998 pid=1823 comm="cosmic-greeter")
out 06 14:20:54 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTk
out 06 14:20:54 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Dark
out 06 14:20:54 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Mode
out 06 14:20:55 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTk
out 06 14:20:55 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Dark
out 06 14:20:55 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Mode
out 06 14:20:57 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTk
out 06 14:20:57 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Dark
out 06 14:20:57 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Mode
out 06 14:21:01 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTk
out 06 14:21:01 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Dark
out 06 14:21:01 axolotl .cosmic-greeter-wrapped[1823]: Failed to create watcher for com.system76.CosmicTheme.Mode
out 06 14:21:08 axolotl greetd[1727]: pam_unix(greetd:session): session closed for user cosmic-greeter
out 06 14:21:18 axolotl (sd-pam)[1733]: pam_unix(systemd-user:session): session closed for user cosmic-greeter
```
