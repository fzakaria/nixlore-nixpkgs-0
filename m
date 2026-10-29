From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.hpuefi-mod: `kernel/drivers/hpuefi/hpuefi.ko.cer: No such file or directory`
Date: Thu, 29 Oct 2026 15:40:26 +0000
Message-ID: <580559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580559
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

when `hpuefi-mod` is added to `boot.extraModulePackages`, `linux-7.3-modules` complains that `kernel/drivers/hpuefi/hpuefi.ko.cer` is not found

### Steps to reproduce

- add `boot.extraModulePackages = [ config.boot.kernelPackages.hpuefi-mod ];` in nixos configuration
- run `nixos-rebuild test`
- receive said error from `linux-7.3-modules` build

### Minimal reproducer

```nix

```

### Expected behaviour

`linux-7.3-modules` build without errors

### Screenshots

_No response_

### Relevant log output

```console
structuredAttrs is enabled
created 143 symlinks in user environment
structuredAttrs is enabled
kernel version is 7.3.0
cat: kernel/drivers/hpuefi/hpuefi.ko.cer: No such file or directory
```

### Additional context

since there is [a newer version of `hpuefi-mod`](https://ftp.hp.com/pub/caps-softpaq/cmit/linuxtools/HP_LinuxTools.html#:~:text=VERSION%203%2E26), i try to override the nixpkgs version with the upstream one to no avail

also, the newer version requires no `substituteInPlace` in `postPatch`, as this log shows:
```log
Running phase: unamePreHook
@nix { "action": "setPhase", "phase": "unamePreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation hpuefi-mod-3.07: ERROR: pattern \&\(\(p\)-\>flags\) doesn't match anything in file 'hpuefi.h'
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261023.3ec6363`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36pre20261020_f3f18483`
 - nixpkgs: `/nix/store/zqznszbq59yjk0cm3ray4pfyglaps6qb-source`



### Notify maintainers

@tomodachi94 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580559
