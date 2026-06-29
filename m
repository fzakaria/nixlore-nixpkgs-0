From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/virtualisation/vmware-guest.nix: Unable to mount filesystem after flake update
Date: Mon, 29 Jun 2026 09:13:01 +0000
Message-ID: <536590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536590
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After upgrading my flake to the latest version vmware fuse wasn't able to mount the file system 

nixpkgs previous rev: `567a49d1913ce81ac6e9582e3553dd90a955875f`
nixpkgs new rev: `e73de5be04e0eff4190a1432b946d469c794e7b4`


Seems to be a missing package on the vmhgfs-fuse since I see this error when I run `vmhgfs-fuse --version`

```
On calling fusermount posix_spawn failed: No such file or directory
Running 'fusermount3 --version' failed
```

### Steps to reproduce

need to mount a driver (I am mounting a Mac file sytem, not sure if this causes issues on Linux):

``` nix
  fileSystems."/mnt/shared" = {
    device = ".host:/";
    fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";
    options = [
      "umask=22"
      "uid=1000"
      "gid=100"
      "allow_other"
      "defaults"
      "auto_unmount"
    ];
  };
```


``` bash
nix flake update --flake # to this revision e73de5be04e0eff4190a1432b946d469c794e7b4
sudo nixos-rebuild switch --flake
```

### Expected behaviour

NixOS being able to mount the folder that was previously being mounted before the update.

### Screenshots

_No response_

### Relevant log output

```console
Systemctl output:


Failed to restart run-vmblock\x2dfuse.mount
the following new units were started: NetworkManager-dispatcher.service, sysinit-reactivation.target, systemd-hostnamed.service, systemd-tmpfiles-resetup.service
warning: the following units failed: run-vmblock\x2dfuse.mount
× run-vmblock\x2dfuse.mount - VMware vmblock fuse mount
     Loaded: loaded (/proc/self/mountinfo; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-06-29 09:42:23 WEST; 1s ago
   Duration: 14min 26.964s
 Invocation: 26af97f360ab471aad01e68fb8e45a1b
      Where: /run/vmblock-fuse
       What: /nix/store/m1h5qmd1q1xd28m44cq3ppif7qgg4jbz-open-vm-tools-13.0.5/bin/vmware-vmblock-fuse
       Docs: https://github.com/vmware/open-vm-tools/blob/master/open-vm-tools/vmblock-fuse/design.txt
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2M
        CPU: 2ms

jun 29 09:42:23 devbox systemd[1]: Mounting VMware vmblock fuse mount...
jun 29 09:42:23 devbox mount[8201]: mount: /run/vmblock-fuse: wrong fs type, bad option, bad superblock on /nix/store/m1h5qmd1q1xd28m44cq3ppif7qgg4jbz-open-vm-tools-13.0.5/bin/vmware-vmblock-fuse, missing codepage or helper program, or other error.
jun 29 09:42:23 devbox mount[8201]:        dmesg(1) may have more information after failed mount system call.
jun 29 09:42:23 devbox systemd[1]: run-vmblock\x2dfuse.mount: Mount process exited, code=exited, status=32/n/a
jun 29 09:42:23 devbox systemd[1]: run-vmblock\x2dfuse.mount: Failed with result 'exit-code'.
jun 29 09:42:23 devbox systemd[1]: Failed to mount VMware vmblock fuse mount.
```

### Additional context

Before update:
```
vmhgfs-fuse --version
vmhgfs-fuse: version 1.6.12.0

FUSE library version 3.17.4
using FUSE kernel interface version 7.40
fusermount3 version: 3.17.4
```


After update: 
```
vmhgfs-fuse --version
vmhgfs-fuse: version 1.6.12.0

FUSE library version 3.17.4
using FUSE kernel interface version 7.40
On calling fusermount posix_spawn failed: No such file or directory
Running 'fusermount3 --version' failed
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-so

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/536590
