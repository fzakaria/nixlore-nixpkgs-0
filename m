From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: Dbus connection error
Date: Sun, 27 Sep 2026 01:58:14 +0000
Message-ID: <567313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567313
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I'm using `run0`. Recently, NixOS has been failing to switch to a new configuration. It appears to be running into a D-Bus connection error.

https://github.com/nixos/nixpkgs/commit/5c636d929789e0e35164d82ac543ab6c91b6538f (@luochen1990) seems to be the commit which introduced this bug. Also possibly related to https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5690794974, but I'm not sure.

### Steps to reproduce

Switch to a new NixOS configuration with `run0` as the evaluation strategy. `sudo` is unavailable on the system.

The concrete command is `nh os switch .#FLAKE --evaluation-strategy run0`, but the error occurs even when I run `run0 /nix/store/imdbkd316sgz3drcs3a3gc1cz0702czx-nixos-system-li-26.11.20260914.efe6f07/bin/switch-to-configuration switch` directly.

### Expected behaviour

Switch to the new configuration successfully.

### Screenshots

_No response_

### Relevant log output

From `journalctl` after I run `nh os switch`:

```console
Sep 27 10:30:04 li nixos[336690]: switching to system configuration /nix/store/imdbkd316sgz3drcs3a3gc1cz0702czx-nixos-system-li-26.11.20260914.efe6f07 failed (status>
Sep 27 10:30:04 li systemd[1]: run-p336620-i336621.service: Main process exited, code=exited, status=4/NOPERMISSION
Sep 27 10:30:04 li systemd[1]: run-p336620-i336621.service: Failed with result 'exit-code'.
```

From `run0 /nix/store/imdbkd316sgz3drcs3a3gc1cz0702czx-nixos-system-li-26.11.20260914.efe6f07/bin/switch-to-configuration switch` run directly on a graphical terminal (Wayland/Niri):

```console
Checking switch inhibitors... done
Skipping "/boot/EFI/systemd/systemd-bootx64.efi", same boot loader version in place already.
Skipping "/boot/EFI/BOOT/BOOTX64.EFI", same boot loader version in place already.
activating the configuration...
setting up /etc...
reloading user units for akirakomamura...
restarting the following user units: nixos-activation.service
reloading user units for root...
Error: Failed to open dbus connection
Caused by:
    Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
warning: user activation for root failed
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
```

### Additional context

I asked AI about this issue, and below is relevant information. The root session only exists because loginctl is run via `run0`, so no other root session is open.

> $ run0 loginctl show-user root -p Linger
> Linger=no

> $ run0 loginctl list-sessions
> SESSION  UID USER          SEAT  LEADER CLASS            TTY   IDLE SINCE
      2 1000 akirakomamura -     2719   manager          -     no   -    
     26    0 root          -     262800 user-early-light pts/4 no   -    
      3 1000 akirakomamura seat0 4868   user             tty1  no   -





### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260914.efe6f07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/88fzrwn6nm6d4bif7df2ffprfm3cd3lp-source`

The nixpkgs revision: efe6f071ede9d21c37462d2d6682d5e670099684

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567313
