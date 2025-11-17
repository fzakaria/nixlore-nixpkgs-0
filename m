From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wireguard-networkd: `privateKeyFile` changes to secret file not reflected on update
Date: Mon, 17 Nov 2025 17:55:33 +0000
Message-ID: <462637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462637
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

in order to ensure sensitive values would not end up in the nix store, i set `networking.wireguard.interfaces.<name>.privateKeyFile` using a secret, in my case using [vars](https://github.com/Lassulus/vars).

to account for wireguard credential expiry, after a while i would adjust the content of that secret file, then rebuilding my nixos configuration.

however, as per `doas wg show all private-key`, such changes would appear not to get picked up on a simple rebuild - tho first rebuilding with the wireguard interface omitted would make it update (once reenabled).

### Steps to reproduce

1. use `networking.wireguard` with `useNetworkd` enabled
1. use a secret file (i.e. non-nixy file path) for `networking.wireguard.interfaces.<name>.privateKeyFile`
1. rebuild nixos config
1. verify value by `doas wg show all private-key`
1. change content of the aforementioned secret file
1. rebuild nixos config
1. recheck value by `doas wg show all private-key`
1. find that the manual change is not reflected

### Expected behaviour

`doas wg show all private-key` demonstrates updated secret value is used on rebuild.

### Screenshots

n/a

### Relevant log output
```console
n/a
```
### Additional context

since this attribute goes thru systemd's credentials feature, i wonder if that might relate.
i'm not confident my issue is specific to wireguard, tho that's where i ran into it myself.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11pre860591.ad4e6dd68c30`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- nixpkgs: `/nix/store/1zi2fb5jgncsnnmpnq6kyg498jia4hf3-source`

### Notify maintainers

@majiir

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462637
