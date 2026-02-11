From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lemurs: `lemurs` + `labwc` cannot login
Date: Wed, 11 Feb 2026 13:06:42 +0000
Message-ID: <489407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489407
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`lemurs` + `labwc` works fine when I use arch linux.

But `lemurs` + `labwc` cannot login when use nixos.

workaround with `sddm` + `labwc` for nixos.

### Steps to reproduce

## actual

`lemurs` + `labwc` works fine when I use arch linux.

But `lemurs` + `labwc` cannot login when use nixos.
```nix
  environment.systemPackages = with pkgs; [
    lemurs

    labwc
  ];

  services.displayManager.lemurs.enable = true;

  services.displayManager.sessionPackages = with pkgs; [ labwc ];
```
lemurs.log
```txt
[2026-02-11T12:35:35Z INFO  lemurs] Main lemurs logger is running
[2026-02-11T12:35:35Z INFO  lemurs] Switching to tty 1
[2026-02-11T12:35:35Z INFO  lemurs] UI booted up
[2026-02-11T12:35:35Z INFO  lemurs::post_login] Added environment 'labwc' from wayland sessions
[2026-02-11T12:35:35Z WARN  lemurs::post_login] Failed to read from the X folder '/etc/lemurs/wms'
[2026-02-11T12:35:35Z WARN  lemurs::post_login] Failed to read from the wayland folder '/etc/lemurs/wayland'
[2026-02-11T12:35:35Z INFO  lemurs::info_caching] Attempting to get a cached information from '/var/cache/lemurs'
[2026-02-11T12:35:35Z INFO  lemurs::info_caching] Read cache file and found environment 'labwc' and username 'reproduce'
[2026-02-11T12:35:35Z INFO  lemurs::ui] Loading username 'reproduce' from cache
[2026-02-11T12:35:35Z INFO  lemurs::ui] Loading environment 'labwc' from cache
[2026-02-11T12:35:43Z INFO  lemurs] Starting new session for 'reproduce' in environment 'Wayland { script_path: "labwc" }'
[2026-02-11T12:35:43Z INFO  lemurs::post_login::env_variables] Setting XDG Session Parameters
[2026-02-11T12:35:43Z INFO  lemurs::env_container] Set environment variable 'XDG_SESSION_CLASS' to 'user'
[2026-02-11T12:35:43Z INFO  lemurs::env_container] Set environment variable 'XDG_SESSION_TYPE' to 'wayland'
[2026-02-11T12:35:43Z INFO  lemurs::post_login::env_variables] Clearing XDG preemptively to set later
[2026-02-11T12:35:43Z INFO  lemurs::env_container] Preemptively removed environment variable 'XDG_SESSION_CLASS'
[2026-02-11T12:35:43Z INFO  lemurs::auth] Login attempt for 'reproduce'
[2026-02-11T12:35:43Z INFO  lemurs::auth::pam] Started opening session
[2026-02-11T12:35:43Z INFO  lemurs::auth::pam] Gotten Authenticator
[2026-02-11T12:35:43Z INFO  lemurs::auth::pam] Got handler
[2026-02-11T12:35:43Z INFO  lemurs::auth::pam] Validated account
[2026-02-11T12:35:44Z INFO  lemurs::auth::pam] Opened session
[2026-02-11T12:35:44Z INFO  lemurs::ui] Setting cached information
[2026-02-11T12:35:44Z INFO  lemurs::info_caching] Attempting to set cache: /var/cache/lemurs
[2026-02-11T12:35:44Z INFO  lemurs::info_caching] Successfully set username in cache file
[2026-02-11T12:35:44Z INFO  lemurs::post_login::env_variables] Setting XDG Seat Variables
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'XDG_SEAT' to 'seat0'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'XDG_VTNR' to '1'
[2026-02-11T12:35:44Z INFO  lemurs::post_login::env_variables] Setting XDG Session Variables
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Skipped setting environment variable 'XDG_RUNTIME_DIR'. It was already set to '/run/user/1000'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Skipped setting environment variable 'XDG_SESSION_ID'. It was already set to 'c1'
[2026-02-11T12:35:44Z INFO  lemurs::post_login::env_variables] Setting Basic Environment Variables
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Successfully changed working directory to /home/reproduce!
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'HOME' to '/home/reproduce'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'SHELL' to '/run/current-system/sw/bin/bash'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'USER' to 'reproduce'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'LOGNAME' to 'reproduce'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'PATH' to '/run/current-system/sw/bin'
[2026-02-11T12:35:44Z INFO  lemurs::post_login::env_variables] Setting XDG Common Paths
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'XDG_CONFIG_HOME' to '/home/reproduce/.config'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'XDG_CACHE_HOME' to '/home/reproduce/.cache'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'XDG_DATA_HOME' to '/home/reproduce/.local/share'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Set environment variable 'XDG_STATE_HOME' to '/home/reproduce/.local/state'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Skipped setting environment variable 'XDG_DATA_DIRS'. It was already set to '/nix/store/8j5vdgkrw7lxls5y7aw1vg6mj9qli1ki-desktops/share:/home/reproduce/.nix-profile/share:/nix/profile/share:/home/reproduce/.local/state/nix/profile/share:/etc/profiles/per-user/reproduce/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share'
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Skipped setting environment variable 'XDG_CONFIG_DIRS'. It was already set to '/etc/xdg:/home/reproduce/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/reproduce/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/reproduce/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg'
[2026-02-11T12:35:44Z INFO  lemurs::post_login] Starting Wayland session
[2026-02-11T12:35:44Z INFO  lemurs::auth::utmpx] Adding UTMPX record
[2026-02-11T12:35:44Z INFO  lemurs::auth::utmpx] Added UTMPX record
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Removing session environment variables
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Reverting to environment before session
[2026-02-11T12:35:44Z INFO  lemurs::env_container] Reverting to environment before session
[2026-02-11T12:35:44Z INFO  lemurs] Waiting for environment to terminate
[2026-02-11T12:35:44Z INFO  lemurs::post_login] Waiting for client to exit
[2026-02-11T12:35:56Z INFO  lemurs::post_login::wait_with_log] Joining with logging thread.
[2026-02-11T12:35:56Z INFO  lemurs::post_login] Client exited with exit code `exit status: 1`
[2026-02-11T12:35:56Z INFO  lemurs] Environment terminated. Returning to Lemurs...
[2026-02-11T12:35:56Z INFO  lemurs::auth::utmpx] Removing UTMPX record
```
lemurs.client.log
```txt
00:00:00.302 [ERROR] [libseat] [libseat/backend/seatd.c:66] Could not connect to socket /run/seatd.sock: Permission denied
00:00:00.304 [ERROR] [libseat] [common/terminal.c:162] Could not open target tty: Permission denied
00:00:00.304 [ERROR] [libseat] [seatd/seat.c:70] Could not open tty0 to update VT: Permission denied
00:00:00.304 [ERROR] [libseat] [common/terminal.c:162] Could not open target tty: Permission denied
00:00:00.304 [ERROR] [libseat] [seatd/seat.c:80] Could not open terminal for VT 0: Permission denied
00:00:00.304 [ERROR] [libseat] [seatd/seat.c:544] Could not open VT for client
00:00:00.304 [ERROR] [libseat] [common/terminal.c:162] Could not open target tty: Permission denied
00:00:00.304 [ERROR] [libseat] [seatd/seat.c:94] Could not open terminal to clean up VT 0: Permission denied
00:00:10.306 [ERROR] [backend/backend.c:105] Timeout waiting session to become active
00:00:10.306 [ERROR] [backend/backend.c:399] Failed to start a DRM session
00:00:10.306 [ERROR] [../src/server.c:466] unable to create backend

Some friendly trouble-shooting help
===================================

If a seat could not be created, this may be caused by lack of permission to the
seat, input and video groups. If you are using a systemd setup, try installing
polkit (sometimes called policykit-1). For other setups, search your OS/Distro's
documentation on how to use seatd, elogind or similar. This is likely to involve
manually adding users to groups.

If the above does not work, try running with `WLR_RENDERER=pixman labwc` in
order to use the software rendering fallback
```
## workaround

workaround with `sddm` + `labwc` for nixos.
```nix
  environment.systemPackages = with pkgs; [
    # sddm

    labwc
  ];

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;

  services.displayManager.sessionPackages = with pkgs; [ labwc ];
```
### Expected behaviour

`lemurs` + `labwc` works fine

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05pre942779.d6c719321308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ddk3kn70m23phndxmw213bp1l9rsx35z-nixos/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489407
