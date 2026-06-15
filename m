From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/yggdrasil: systemd unit makes empty /private-key file
Date: Mon, 15 Jun 2026 14:33:43 +0000
Message-ID: <531972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531972
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

It seems that a empty file is created in the root directory named `private-key`, I think it's caused by this line, but I don't know what to set it to.
https://github.com/NixOS/nixpkgs/blob/ad524718501f3fcd2ad76fcc189d7326269f5a1e/nixos/modules/services/networking/yggdrasil.nix#L330

### Steps to reproduce

This is a redacted snippet of my configuration:
```
{ config, ... }:

{
  age.secrets.yggdrasil.file = ../age/yggdrasil-${config.networking.hostName}.age;

  services.yggdrasil = {
    enable = true;
    persistentKeys = false; # keys stored in config
    settings.PrivateKeyPath = config.age.secrets.yggdrasil.path;
  };
}
```

I believe this to be reproducible without needing to use the age module, by putting "/root/example-key-path" in the `services.yggrasil.settings.PrivateKeyPath` setting, but I haven't tried doing so.

It makes a systemd unit like so:
```
[Unit]
After=network-pre.target
Before=network.target
Description=Yggdrasil Network Service
Wants=network.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/pg0h4abp75vwjrv8ndiy21cxln7ijibz-glibc-locales-2.42-61/lib/locale/locale-archive"
Environment="PATH=/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin:/nix/store/c1cjgg6p8m8fssivzrc2p13mwwml3p3v-findutils-4.10.0/bin:/nix/store/gn94gpcp5q08x4v6g8mvw8v4r65rcjzk-gnugrep-3.12/bin:/nix/store/kgxafhycw2kybbqih759ykc2043qyi5j-gnused-4.9/bin:/nix/store/a8avqfxd649rfgfpqldja6v38ljb8fj5-systemd-260.1/bin:/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/sbin:/nix/store/c1cjgg6p8m8fssivzrc2p13mwwml3p3v-findutils-4.10.0/sbin:/nix/store/gn94gpcp5q08x4v6g8mvw8v4r65rcjzk-gnugrep-3.12/sbin:/nix/store/kgxafhycw2kybbqih759ykc2043qyi5j-gnused-4.9/sbin:/nix/store/a8avqfxd649rfgfpqldja6v38ljb8fj5-systemd-260.1/sbin"
Environment="TZDIR=/nix/store/v2hsfkf03b3l79rhcxw4nq7w79kr3qkw-tzdata-2026b/share/zoneinfo"
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
BindReadOnlyPaths=%d/private-key:/private-key
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
DynamicUser=true
ExecReload=/nix/store/9ypz3flqsrl5xl495mm8h645gadjsxi1-coreutils-9.11/bin/kill -HUP $MAINPID
ExecStart=/nix/store/ph5wky416smr7h23fvrwyifx3ws7kfs5-unit-script-yggdrasil-start/bin/yggdrasil-start 
LoadCredential=private-key:/run/agenix/yggdrasil
MemoryDenyWriteExecute=true
ProtectControlGroups=true
ProtectHome=tmpfs
ProtectKernelModules=true
ProtectKernelTunables=true
Restart=always
RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6 AF_NETLINK
RestrictNamespaces=true
RestrictRealtime=true
RuntimeDirectory=yggdrasil
RuntimeDirectoryMode=0750
StateDirectory=yggdrasil
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged @keyring

[Install]
WantedBy=multi-user.target
```

Which makes that empty `/private-key` file.

### Expected behaviour

The yggdrasil service working without needing to drop an empty file.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`

### Notify maintainers

@gazally @nagy @pinpox 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531972
