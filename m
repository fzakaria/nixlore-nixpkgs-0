From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation/virtualbox-host: drivers missing
Date: Fri, 26 Sep 2025 10:12:58 +0000
Message-ID: <446298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446298
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

since about 1-2 weeks the virtualbox drivers are missing and its not possible to run any VMs via Virtualbox
```
michal@dinth-nixos-desktop:~/ > lsmod | grep vbox
michal@dinth-nixos-desktop:~/ > modprobe vboxdrv
modprobe: FATAL: Module vboxdrv not found in directory /run/booted-system/kernel-modules/lib/modules/6.16.8
```

### Steps to reproduce

The only thing ive done before VB stopped working was:
1. nix fluke update
2. sudo nixos-rebuild switch --flake  .#dinth-nixos-desktop --impure --upgrade

### Expected behaviour

vbox modules should be available on the system and loaded

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My nix config:
https://github.com/Dinth/nixos-config/blob/b5563495cf2cb294af4b080fe15259552b9d6dcd/modules/system/virtualisation.nix#L20

### System metadata

michal@dinth-nixos-desktop:~/ > nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- channels(root): `"nixos-25.05"`
- nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/446298
