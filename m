From: "roshanrags" <roshanrags@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Review and clean up system.requiredKernelConfig in the systemd module
Date: Fri, 22 May 2026 08:14:51 +0000
Message-ID: <522946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522946
X-GitHub-Login: roshanrags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [systemd module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix) sets the [`system.requiredKernelConfig`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L755C5-L755C32) option to include kernel config flags required by systemd. A good source of the configs required is the [systemd README](https://github.com/systemd/systemd/blob/main/README) which is where I assume the list was originally filled from. However it seems like the list is out of date.

Of key importance, and how I came across this issue, is the `CRYPTO_USER_API_HASH` config which is associated with `AF_ALG` sockets which got hit with the recent [copy.fail](https://copy.fail) vulnerabilities. While this config is particular is not subject to the aforementioned vulnerabilities as far as I know, it makes it hard to disable the kernel crypto APIs wholesale as it is considered a required config.

Systemd did have this config as required in previous versions (e.g. v233) but does not anymore from what I can tell. Hence, it should be removed from the required configs list. While removing just this option is an easy fix (happy to open a PR), I would also like to ask for a review of the full config list.

This is the current required config list from the systemd module (master):
```
      "DEVTMPFS"
      "CGROUPS"
      "INOTIFY_USER"
      "SIGNALFD"
      "TIMERFD"
      "EPOLL"
      "NET"
      "SYSFS"
      "PROC_FS"
      "FHANDLE"
      "CRYPTO_USER_API_HASH"
      "CRYPTO_HMAC"
      "CRYPTO_SHA256"
      "DMIID"
      "AUTOFS_FS"
      "TMPFS_POSIX_ACL"
      "TMPFS_XATTR"
      "SECCOMP"
```

And the required configs from systemd's readme (v260.1):
```
          CONFIG_DEVTMPFS
          CONFIG_CGROUPS (it is OK to disable all controllers)
          CONFIG_INOTIFY_USER
          CONFIG_SIGNALFD
          CONFIG_TIMERFD
          CONFIG_EPOLL
          CONFIG_UNIX (it requires CONFIG_NET, but every other flag in it is not necessary)
          CONFIG_SYSFS
          CONFIG_PROC_FS
          CONFIG_FHANDLE (libudev, mount and bind mount handling)
```

Notes:
1. `DEVTMPFS` to `FHANDLE` are present
2. `UNIX` is now required in addition to `NET`
3. The `CRYPTO_*` configs are not there at all
4. The other configs are optional but recommended to include

2 and 3 are the actionable items here.

Tagging a few systemd maintainers: @flokli @nikstur @ElvishJerricco @aanderse 

P.S. I don't know if it is too late to land this in 26.05, but here's a pretty please 🥺 👉 👈

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522946
