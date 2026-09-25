From: "frenzylag" <frenzylag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/initrd: skip systemd-in-initrd by default on <4GB RAM (sd-boot allocation bug)
Date: Fri, 25 Sep 2026 03:28:32 +0000
Message-ID: <566703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566703
X-GitHub-Login: frenzylag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

hello, my symptom: i installed NixOS 26.11 on my lenovo ideapad 100s
14-ibr with very buggy UEFI firmware (InsydeH2O), so i needed to use
archlinux live iso to install nixos. i installed it, tried to boot -
black screen. tried to press power button once (without holding) -
immediately poweroff, so kernel not even loaded.

i found that this is the same bug as https://github.com/systemd/systemd/issues/36706 (systemd-boot
fails to allocate large initrd below 4GB).

and i wanna post idea to fix it: how about add check if RAM < 3.7G in
nixos-generate-config -> disable systemd-initrd (mkDefault)? i hope it
will fix the allocation bug.

why 3.7G, not 4G: because some PCs (like mine) reserve some RAM for VRAM,
mine is 2G and 200M got reserved for VRAM so i have only 1.8G.

### Steps to reproduce

needed pc with 2G RAM for example, VM maybe will be good but i dont tried it

1. instakl nixos with systemd-boot
2. boot to systemd-boot
3. select NixOS
4. on VM - try wait some, on real PC - try press power button once, dont hold it
On VM: if in 5 minutes nothing appeared - bug working
on real pc: if pc shutdowns immediattly - bug working, kernel not even loaded

### Expected behaviour

i dont understand very well what i need to describe here... maybe i need describe what would happen if bug not works? if yes: an Linux kernel would be loaded as default and everything would works fine maybe

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

i cant run it because i didnt fixed an problem and i didnt loaded i to system. but i will try fix the problem and send it
UPD: [root@nixpad:~]# nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (18.7 KiB download, 60.0 KiB unpacked):
  /nix/store/dp0zdsysxsli2xncj4prvhsik08qn697-stdenv-linux
copying path '/nix/store/dp0zdsysxsli2xncj4prvhsik08qn697-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.53, NixOS, 26.11 (Zokor), 26.11pre1078969.34ca302a9572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ydkqh3z9sin9250r4c60r6ylsgqjczc9-nixpkgs/nixpkgs`

[root@nixpad:~]#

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

UPD: i fixed problem, an AI helped me, so: needed to disable systemd-initrd. how to do: add an `boot.initrd.systemd.enable = false;` to your `configuration.nix`.
i accidentally installed NixOS 26.11, but im thinking that problem still on 26.05, so im edited everything from 26.05 to 26.11, keep it in mind.

So, before maintainers will fix this bug, users can try add `boot.initrd.systemd.enable = false;` to their `configuration.nix` after running `nixos-generate-config`, or ever to `hardware-configuration.nix`, but it dont recommended to do.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566703
