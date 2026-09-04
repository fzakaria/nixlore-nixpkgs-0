From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networking.supplicant:Supplicant is only started for `multi-user` but not for ethernet interfaces
Date: Fri, 04 Sep 2026 17:16:32 +0000
Message-ID: <559964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559964
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The `networking.supplicant` option does only spawn one instance for `multi-user`, but not for my actual Ethernet devices

### Steps to reproduce

```nix
networking.supplicant.LAN = {
  extraConf = ''
    ap_scan=0
  '';
}
```

Observe that only `systemctl status supplicant-lan@multi-user.service` is instantiated, despite there being Ethernet interfaces:

```console
$networkctl
IDX LINK    TYPE     OPERATIONAL SETUP
  1 lo      loopback carrier     unmanaged
  2 eno8303 ether    routable    configured
  3 eno8403 ether    no-carrier  configuring

3 links listed.
```

### Expected behaviour

`supplicant-lan@eno8303.service` and `supplicant-lan@eno8303.service` are started.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.144, NixOS, 26.05 (Yarara), 26.05.20260707.0ad6f47`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, aarch64_be-linux, alpha-linux, armv6l-linux, armv7l-linux, i686-linux, i686-windows, loongarch64-linux, mips-linux, mips64-linux, mips64-linuxabin32, mips64el-linux, mips64el-linuxabin32, mipsel-linux, powerpc-linux, powerpc64-linux, powerpc64le-linux, riscv32-linux, riscv64-linux, sparc-linux, sparc64-linux, wasm32-wasi, wasm64-wasi, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/wucke13/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/wucke13/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/wucke13/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/wucke13/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lpvisrx9j2l4rrd6wd8p5152kr9f41rn-lix-2.95.2/share`
find: Failed to restore initial working directory: /home/zaes_wa: Permission denied
 - channels(root): `"nixos-24.11"`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559964
