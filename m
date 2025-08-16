From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trezord: systemd unit crashes when device is not plugged in
Date: Sat, 16 Aug 2025 02:38:52 +0000
Message-ID: <434125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434125
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

if the Trezor is not plugged in, `trezord.service` fails to start. If this happens, `trezor-suite` is not able to connect to the Trezor even if it is plugged in---the only workaround I have found is to manually restart `trezord.service` whenever I plug in the Trezor.

### Steps to reproduce

Set `services.trezord.enable` in your config and run `systemctl start trezord`.

### Expected behaviour

`trezord.service` should not require a manual restart on USB hotplug, and should not degrade `systemd` status by default.

### Screenshots

_No response_

### Relevant log output

```console
`trezord.service` log:

Aug 15 22:33:20 walt-laptop systemd[1]: Started Trezor Bridge.
Aug 15 22:33:20 walt-laptop trezord-go[661595]: 2025/08/15 22:33:20 trezord v2.0.33 (rev 2680d5e) is starting
Aug 15 22:33:20 walt-laptop trezord-go[661595]: 2025/08/15 22:33:20 libusb: error when initializing LibUSB.
Aug 15 22:33:20 walt-laptop trezord-go[661595]: If you run trezord in an environment without USB (for example, docker or travis), use '-u=false'. For example, './trezord-go -e 21324 -u=false'.
Aug 15 22:33:20 walt-laptop trezord-go[661595]: Original error: LIBUSB_ERROR_OTHER
Aug 15 22:33:20 walt-laptop systemd[1]: trezord.service: Main process exited, code=exited, status=1/FAILURE
Aug 15 22:33:20 walt-laptop systemd[1]: trezord.service: Failed with result 'exit-code'.
```

### Additional context

Possibly related to [this](https://github.com/trezor/trezor-suite/issues/2615), but this bug occurs even when `trezor-suite` is not run (and is extra annoying since it sets the `systemd` status to `degraded`).

### System metadata

```
fetching path input 'path:/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source'
 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250726.17f6bd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: aarch64-linux
Additional system types: i686-linux, x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/waltmck/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/waltmck/.nix-profile/etc/xdg/nix/nix.conf:/home/waltmck/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/waltmck/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/waltmck/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fc2fahbbjjnpkp39isvi07vp7gywq9kn-lix-2.91.3/share`
 - nixpkgs: `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source`
```

### Notify maintainers

@canndrew @jb55 @prusnak @mmahut @1000101 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434125
