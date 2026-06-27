From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualization: virtualisation.useEFIBoot and virtualisation.qemu do not exist
Date: Sat, 27 Jun 2026 14:04:13 +0000
Message-ID: <536051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536051
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

virt-manager does not show UEFI (OVMF) as available boot option, even though the package is installed.

Since many months I have removed these 2 options that I found on search.nixos.org, because nix tells me they dont exist.

```nix
virtualisation = {
        useEFIBoot = true;
        qemu.guestAgent.enable = true;
};
```

### Steps to reproduce

enable those 2 options and rebuild

### Expected behaviour

they are shown and seem essential so they should work

### Screenshots

_No response_

### Relevant log output

```console
error: The option `virtualisation.qemu' does not exist. Definition values:
       - In `/nix/store/fmf45pahn2nxrh90g9slhgdzm350pk4h-source/configuration/modules/packages.nix':
           {
             guestAgent = {
               enable = true;
             };
           }

       Did you mean `virtualisation.xen', `virtualisation.incus' or `virtualisation.kvmgt'?
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."PC".config.system.build.nixos-rebuild' --no-link' returned non-zero exit status 1.


       error: The option `virtualisation.useEFIBoot' does not exist. Definition values:
       - In `/nix/store/ajf4vmm9lrhjhmhcmif3w2v6ry3qjsq5-source/configuration/modules/packages.nix': true

       Did you mean `virtualisation.cri-o', `virtualisation.hypervGuest' or `virtualisation.kvmgt'?
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."PC".config.system.build.nixos-rebuild' --no-link' returned non-zero exit status 1.
```

### Additional context

I am on NixOS unstable with flakes enabled, updated yesterday. The bug exists since quite a while.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`


### Notify maintainers

libvirt: @fpletz @lovesegfault @phip1611 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536051
