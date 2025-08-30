From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/yggdrasil: `settings` are not shell-escaped
Date: Sat, 30 Aug 2025 11:27:43 +0000
Message-ID: <438591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438591
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/960f16697f70505d7c668616d447862a42603b10/nixos/modules/services/networking/yggdrasil.nix#L200-L213

`cfg.settings` is converted to JSON and then treated as good enough. The broad command line will probably break if `'` (quote character) is passed to any of fields (`NodeInfo` is the most probable one, as it is [documented as a free-form section](https://yggdrasil-network.github.io/configurationref.html#nodeinfo))

### Steps to reproduce

Add
```nix
services.yggdrasil.enable = true;
services.yggdrasil.settings.NodeInfo = " '; cat /etc/passwd # ";
```
to `configuration.nix` and nixos-rebuild switch.

Observe activation failing because of `yggdrasil.service`, and observe contents of `/etc/passwd` in journalctl

### Expected behaviour

Yggdrasil service starts without errors and `settings` are correctly escaped

### Screenshots

_No response_

### Relevant log output

```console
$ journalctl -eu yggdrasil
...
Aug 30 14:12:02 yuuka systemd[1]: Started Yggdrasil Network Service.
Aug 30 14:12:02 yuuka yggdrasil-start[2464265]: {"NodeInfo":"
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: root:x:0:0:System administrator:/root:/run/current-system/sw/bin/bash
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: messagebus:x:4:4:D-Bus system message bus daemon user:/run/dbus:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: polkituser:x:28:994:PolKit daemon:/var/empty:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: gdm:x:132:132:GDM user:/run/gdm:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: systemd-coredump:x:151:991::/var/empty:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: systemd-network:x:152:152::/var/empty:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: systemd-resolve:x:153:153::/var/empty:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: systemd-timesync:x:154:154::/var/empty:/run/current-system/sw/bin/nologin
...
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: nixbld32:x:30032:30000:Nix build user 32:/var/empty:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464288]: nobody:x:65534:65534:Unprivileged account (don't use!):/var/empty:/run/current-system/sw/bin/nologin
Aug 30 14:12:02 yuuka yggdrasil-start[2464265]: panic: open /run/yggdrasil/yggdrasil.conf: no such file or directory
Aug 30 14:12:02 yuuka yggdrasil-start[2464265]: goroutine 1 [running]:
Aug 30 14:12:02 yuuka yggdrasil-start[2464265]: main.main()
Aug 30 14:12:02 yuuka yggdrasil-start[2464265]:         github.com/yggdrasil-network/yggdrasil-go/cmd/yggdrasil/main.go:126 +0x2449
Aug 30 14:12:02 yuuka systemd[1]: yggdrasil.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 30 14:12:02 yuuka systemd[1]: yggdrasil.service: Failed with result 'exit-code'.
Aug 30 14:12:02 yuuka systemd[1]: yggdrasil.service: Scheduled restart job, restart counter is at 1.
...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.05 (Warbler), 25.05.806427.32a4e8794210`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: 
 ```
nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuki/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuki/.nix-profile/etc/xdg/nix/nix.conf:/home/yuki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/yuki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuki/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/729q41ysdsj6wn1ngnrg9m2gq6rlwq3g-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/xm1wr0cf6kpcdfwpi0arknlr5iljy751-lix-2.91.3/share
```
 - channels(root): `""`
 - nixpkgs: `/nix/store/jssgdy4ilmvf0ymxr7xkgdflknxypfzp-source`


### Notify maintainers

@gazally @ehmry @nagy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438591
