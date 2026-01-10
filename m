From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/automatic-timezoned: fails to keep GeoClue alive
Date: Sat, 10 Jan 2026 17:49:53 +0000
Message-ID: <478774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478774
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

automatic-timezoned fails right after GeoClue service shuts down due to inactivity after 60 seconds
Logs look the same as [here](https://github.com/maxbrunet/automatic-timezoned/issues/444) and upstream seems to suggests it is a misconfig

### Steps to reproduce

set `services.automatic-timezoned.enable = true;` check systemctl status of `automatic-systemd.service` and `geoclue.service`

### Expected behaviour

automatic-timezoned communicates geoclue and keeps the service alive

### Screenshots

_No response_

### Relevant log output

```console
Jan 10 17:30:34 Laptopiszcze systemd[1]: Starting Automatically update system timezone based on location...
Jan 10 17:30:34 Laptopiszcze systemd[1]: Started Automatically update system timezone based on location.
Jan 10 17:30:34 Laptopiszcze automatic-timezoned[5128]: [INFO  automatic_timezoned] Starting automatic-timezoned 2.0.105...
Jan 10 17:31:31 Laptopiszcze automatic-timezoned[5128]: Error: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.NoReply"), Some("Message recipient disconnected from message bus without replying"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 2, body: Str, fds: [] })
Jan 10 17:31:31 Laptopiszcze systemd[1]: automatic-timezoned.service: Main process exited, code=exited, status=1/FAILURE
Jan 10 17:31:31 Laptopiszcze systemd[1]: automatic-timezoned.service: Failed with result 'exit-code'.
```

```console
Jan 10 17:30:34 Laptopiszcze systemd[1]: Starting Automatically update system timezone based on location...
Jan 10 17:30:34 Laptopiszcze systemd[1]: Started Automatically update system timezone based on location.
Jan 10 17:30:34 Laptopiszcze automatic-timezoned[5128]: [INFO  automatic_timezoned] Starting automatic-timezoned 2.0.105...
Jan 10 17:31:31 Laptopiszcze automatic-timezoned[5128]: Error: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.NoReply"), Some("Message recipient disconnected from message bus without>
Jan 10 17:31:31 Laptopiszcze systemd[1]: automatic-timezoned.service: Main process exited, code=exited, status=1/FAILURE
Jan 10 17:31:31 Laptopiszcze systemd[1]: automatic-timezoned.service: Failed with result 'exit-code'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05pre923638.5912c1772a44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/ldnrclg8c4m8iggkm0qcfhg21bjrh26i-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nscyf9cwhkzzczlhgm397nd240yfvgvs-lix-2.94.0/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@maxbrunet 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/478774
