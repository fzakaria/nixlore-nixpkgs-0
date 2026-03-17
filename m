From: "ArisoN-ext" <ArisoN-ext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/scx: extraArgs are incorrectly quoted when passed to the scheduler via systemd Environment
Date: Tue, 17 Mar 2026 21:41:55 +0000
Message-ID: <500842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500842
X-GitHub-Login: ArisoN-ext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using services.scx.extraArgs with arguments containing spaces (e.g., ["-m all"]), the service fails to start correctly because the arguments are passed as a single quoted string instead of separate arguments.

### Steps to reproduce

1. Enable the SCX service with spaced arguments:
```nix
services.scx = {
  enable = true;
  scheduler = "scx_bpfland";
  extraArgs = [ "-m all" ];
};
```
2. Run sudo nixos-rebuild switch
3. Check the service status: systemctl status scx

### Expected behaviour

The arguments in extraArgs should be passed to the scheduler binary as separate tokens. For extraArgs = [ "-m" "all" ], the binary should receive -m and all as distinct arguments.

### Screenshots

_No response_

### Relevant log output

```console
# /etc/systemd/system/scx.service -> /nix/store/1744isvad5fxznzawph6ryn6qjk0sn00-unit-scx.service/scx.service
[Unit]
ConditionPathIsDirectory=/sys/kernel/sched_ext
Description=SCX scheduler daemon
StartLimitBurst=2
StartLimitIntervalSec=30

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/nylc158i6k11jvxir7sgzgz1qabkml6c-glibc-locales-2.42-51/lib/locale/locale-archive"
Environment="PATH=/nix/store/hlxw2q9qansq7bn52xvlb5badw3z1v8s-coreutils-9.10/bin:/nix/store/b3rx5wac9hhfxn9120xkcvdwj51mc9z2-findutils-4.10.0/bin>
Environment="SCX_FLAGS='-m all'"
Environment="SCX_SCHEDULER=scx_bpfland"
Environment="TZDIR=/nix/store/54wrxi0bgxyvqmyyfcvfm17qlf600yjs-tzdata-2025c/share/zoneinfo"
ExecStart=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash -c 'exec /nix/store/9xz2gh1vm3alrvk9vvavdwk7s6451sh5-scx_full-1.0.20/bi>
```

### Additional context

_No response_

### System metadata

```
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux
copying path '/nix/store/zkiy4zv8wz3v95bj6fdmkqwql8x1vnhb-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260316.5b2c2d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/cncbwybi5fswwjkg9c76cgwm0bh6wsr9-source`
```

### Notify maintainers

@s0me1newithhand7s 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500842
