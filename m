From: "ValJed" <ValJed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keymapp: segfault in ld-linux at startup on nixos-unstable (works on 3e2cf88)
Date: Sun, 25 Oct 2026 15:50:20 +0000
Message-ID: <578860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578860
X-GitHub-Login: ValJed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Kernel version: 6.18.58

Getting a segfault error when launching keymapp after nix update.
```bash
zsh: segmentation fault (core dumped)
```

If I pin the version to 1.3.6 using this nixpkgs revision it's working: 3e2cf88148e732abc1d259286123e06a9d8c964a.
```nix
  keymappPkgs =
    import (builtins.fetchGit {
      # Descriptive name to make the store path easier to identify
      name = "keymapp";
      url = "https://github.com/NixOS/nixpkgs/";
      ref = "refs/heads/nixpkgs-unstable";
      rev = "3e2cf88148e732abc1d259286123e06a9d8c964a";
    }) {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
```

```nix
environment.systemPackages = [keymappPkgs.keymapp];
```

### Steps to reproduce

Using stable kernel package:
```nix
boot.kernelPackages = pkgs.linuxPackages;
```

Installing keymapp through systemPackages:
```nix
  environment.systemPackages = with pkgs; [
    keymapp
  ]
```

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504";

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    packages.${system}.default = pkgs.keymapp;
  };
}
```

### Expected behaviour

The app should just run.

### Screenshots

_No response_

### Relevant log output

```console
journalctl -b | grep -i keymapp

oct. 25 15:18:38 jeddesktop kernel: .keymapp-wrappe[3857]: segfault at 40ee68 ip 000071ab43a5aa74 sp 00007ffcb5292400 error 7 in ld-linux-x86-64.so.2[25a74,71ab43a36000+2e000] likely on CPU 3 (core 3, socket 0)
oct. 25 15:18:38 jeddesktop systemd-coredump[3858]: Process 3857 (.keymapp-wrappe) of user 1000 terminated abnormally with signal 11/SEGV, processing...
oct. 25 15:18:38 jeddesktop systemd-coredump[3859]: Process 3857 (.keymapp-wrappe) of user 1000 dumped core.
oct. 25 15:18:41 jeddesktop kernel: .keymapp-wrappe[3905]: segfault at 40ee68 ip 0000726290a04a74 sp 00007fffc2e00cb0 error 7 in ld-linux-x86-64.so.2[25a74,7262909e0000+2e000] likely on CPU 8 (core 0, socket 0)
oct. 25 15:18:41 jeddesktop systemd-coredump[3906]: Process 3905 (.keymapp-wrappe) of user 1000 terminated abnormally with signal 11/SEGV, processing...
oct. 25 15:18:41 jeddesktop systemd-coredump[3907]: Process 3905 (.keymapp-wrappe) of user 1000 dumped core.
oct. 25 15:19:27 jeddesktop kernel: .keymapp-wrappe[4705]: segfault at 40ee68 ip 00007e3194a85a74 sp 00007fffeb343800 error 7 in ld-linux-x86-64.so.2[25a74,7e3194a61000+2e000] likely on CPU 1 (core 1, socket 0)
oct. 25 15:19:27 jeddesktop systemd-coredump[4706]: Process 4705 (.keymapp-wrappe) of user 1000 terminated abnormally with signal 11/SEGV, processing...
oct. 25 15:19:27 jeddesktop systemd-coredump[4707]: Process 4705 (.keymapp-wrappe) of user 1000 dumped core.
oct. 25 15:21:33 jeddesktop kernel: .keymapp-wrappe[5130]: segfault at 40ee68 ip 000079940a392a74 sp 00007fff7ae1f430 error 7 in ld-linux-x86-64.so.2[25a74,79940a36e000+2e000] likely on CPU 5 (core 5, socket 0)
oct. 25 15:21:33 jeddesktop systemd-coredump[5131]: Process 5130 (.keymapp-wrappe) of user 1000 terminated abnormally with signal 11/SEGV, processing...
oct. 25 15:21:33 jeddesktop systemd-coredump[5132]: Process 5130 (.keymapp-wrappe) of user 1000 dumped core.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11.20261023.3ec6363`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`

### Notify maintainers

👋🏼  @afh @jankaifer @Shawn8901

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578860
