From: "awlancs" <awlancs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/decklink: fails to build with missing .cer files
Date: Fri, 04 Dec 2026 22:17:55 +0000
Message-ID: <597694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597694
X-GitHub-Login: awlancs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When adding `hardware.decklink.enable = true;`, nixos fails to rebuild

### Steps to reproduce

add `hardware.decklink.enable = true;` to your configuration.nix

### Expected behaviour

nixos should successfully rebuild

### Screenshots

_No response_

### Relevant log output

```console
[admin@tracker:~/typ-nixos]$ sudo nixos-rebuild switch --flake
[sudo] password for admin: 
building the system configuration...
error: Cannot build '/nix/store/6fs59p81452b8annj41wb7ncqw1pqvq9-linux-7.3.7-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/7hfjc8igxbahplmdzn6l2ql5l2csin6i-linux-7.3.7-modules
       Last 5 log lines:
       > created 155 symlinks in user environment
       > kernel version is 7.3.7
       > cat: updates/blackmagic.ko.cer: No such file or directory
       > cat: updates/blackmagic-io.ko.cer: No such file or directory
       > cat: updates/snd_blackmagic-io.ko.cer: No such file or directory
       For full logs, run:
         nix log /nix/store/6fs59p81452b8annj41wb7ncqw1pqvq9-linux-7.3.7-modules.drv
error: Cannot build '/nix/store/q6xz6vr73sfk94ib2bc6lqsf3irvhfdd-nixos-system-tracker-26.11.20261203.dd3cfca.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c1l9vdrhwg3qnj8ps4r6d0qqr7ynac3n-nixos-system-tracker-26.11.20261203.dd3cfca
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."tracker".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

[admin@tracker:~/typ-nixos]$ nix log /nix/store/6fs59p81452b8annj41wb7ncqw1pqvq9-linux-7.3.7-modules.drv
created 155 symlinks in user environment
kernel version is 7.3.7
cat: updates/blackmagic.ko.cer: No such file or directory
cat: updates/blackmagic-io.ko.cer: No such file or directory
cat: updates/snd_blackmagic-io.ko.cer: No such file or directory

-------------

[admin@tracker:~/typ-nixos]$ sudo nixos-rebuild boot --flake
[sudo] password for admin: 
warning: updating lock file "/home/admin/typ-nixos/flake.lock":
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/8c50a710ddca43d7a530fb805ad55bde8d0141c5?narHash=sha256-md0zn0RnwNvPyASas1yG5YUuwQ4ALA6ucL50l0DvqCo%3D' (2026-05-30)
  → 'github:nixos/nixpkgs/dd3cfcafd3168dacca0c76edcb40f60247041ade?narHash=sha256-T8KUB70oTLD9fjeCP0yS2gNVD4FiVTParnFUtZy42oI%3D' (2026-12-03)
building the system configuration...
error: Cannot build '/nix/store/b26wd0d0fk06q9lra8q7v44zzrbdcn9x-linux-6.18.66-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/ipqx36fc0rjbzks4mc3if6ailwnpw6lx-linux-6.18.66-modules
       Last 5 log lines:
       > created 155 symlinks in user environment
       > kernel version is 6.18.66
       > cat: updates/blackmagic.ko.cer: No such file or directory
       > cat: updates/blackmagic-io.ko.cer: No such file or directory
       > cat: updates/snd_blackmagic-io.ko.cer: No such file or directory
       For full logs, run:
         nix log /nix/store/b26wd0d0fk06q9lra8q7v44zzrbdcn9x-linux-6.18.66-modules.drv
error: Cannot build '/nix/store/zy30z3kllpjrsfbcmkjiq68zx1m1cx0i-nixos-system-tracker-26.11.20261203.dd3cfca.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hdli96y26i5mpkdvlhsyjb8ycjjy16dd-nixos-system-tracker-26.11.20261203.dd3cfca
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."tracker".config.system.build.toplevel' --no-link' returned non-zero exit status 1.

[admin@tracker:~/typ-nixos]$          nix log /nix/store/b26wd0d0fk06q9lra8q7v44zzrbdcn9x-linux-6.18.66-modules.drv
created 155 symlinks in user environment
kernel version is 6.18.66
cat: updates/blackmagic.ko.cer: No such file or directory
cat: updates/blackmagic-io.ko.cer: No such file or directory
cat: updates/snd_blackmagic-io.ko.cer: No such file or directory
```

### Additional context

tested on both kernel 6.18.66 and 7.3.7.
old flake was at https://github.com/awlancs/typ-nixos, only change between that and the current failing version is changing from nixpkgs 26.05 (sha256-md0zn0RnwNvPyASas1yG5YUuwQ4ALA6ucL50l0DvqCo=) to 26.11 (sha256-T8KUB70oTLD9fjeCP0yS2gNVD4FiVTParnFUtZy42oI=)

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/8pzpdfjsqyh9scmnn2irimk7iyfig9sr-source`

--------

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/8pzpdfjsqyh9scmnn2irimk7iyfig9sr-source`

### Notify maintainers

@Naxdy (not sure if you're the right person, the module doesn't have `meta.maintainers` as described in the issue template and you're down as a maintainer for the kernel module package)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597694
