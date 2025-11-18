From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/etc/overlay: `mode` results in `fifo` pipes instead of files
Date: Tue, 18 Nov 2025 19:16:17 +0000
Message-ID: <462972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462972
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Setting `mode` on `environemnt.etc` entries with overlayfs etc results in fifo pipes.

```
stat /etc/id_ed25519_sk_nix_build
  File: /etc/id_ed25519_sk_nix_build
  Size: 0         	Blocks: 0          IO Block: 4096   fifo
Device: 0,120	Inode: 440         Links: 1
Access: (0600/prw-------)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 1970-01-01 01:00:01.000000000 +0100
Modify: 1970-01-01 01:00:01.000000000 +0100
Change: 1970-01-01 01:00:01.000000000 +0100
 Birth: -
```

Disabling overlayfs results in a proper file (and this is what i would expect with overlayfs too):
```
  File: /etc/id_ed25519_sk_nix_build
  Size: 484       	Blocks: 8          IO Block: 4096   regular file
Device: 0,114	Inode: 423         Links: 1
Access: (0600/-rw-------)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2025-11-18 19:59:51.647931109 +0100
Modify: 2025-11-18 19:59:16.663897470 +0100
Change: 2025-11-18 19:59:16.663897470 +0100
 Birth: 2025-11-18 19:59:16.663897470 +0100
```

Disabling `mode` results in a symlink (expected):
```
  File: /etc/id_ed25519_sk_nix_build -> /nix/store/cn402svf82c94b0k6z93rn70i77qa8x5-id_ed25519_sk_nix_build
  Size: 67        	Blocks: 8          IO Block: 4096   symbolic link
Device: 0,117	Inode: 440         Links: 1
Access: (0777/lrwxrwxrwx)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 1970-01-01 01:00:01.000000000 +0100
Modify: 1970-01-01 01:00:01.000000000 +0100
Change: 1970-01-01 01:00:01.000000000 +0100
 Birth: -
```

### Steps to reproduce

```nix
{
  environment.etc."id_ed25519_sk_nix_build" = {
    mode = "600";
    text = "test";
  };
  system.etc.overlay.enable = true;
}
```

### Expected behaviour

the file should be an actual file

### Screenshots

_No response_

### Relevant log output

```console
N.A.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/grimmauld/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/grimmauld/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/grimmauld/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/grimmauld/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x58imd6kxmj49r5hiavc85l7qhzk3m1q-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@r-vdp @nikstur 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462972
