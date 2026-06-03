From: "Bahaaio" <Bahaaio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/yazi: YAZI_CONFIG_HOME is always set even if config is empty
Date: Wed, 03 Jun 2026 22:52:12 +0000
Message-ID: <527768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527768
X-GitHub-Login: Bahaaio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When enabling `programs.yazi` in NixOS, the generated yazi wrapper sets `YAZI_CONFIG_HOME` even when no configuration is provided.

### Steps to reproduce

1. In NixOS config, set only `programs.yazi.enable = true;`
2. Rebuild and run `yazi --debug`
3. Observe YAZI_CONFIG_HOME points to a non-existent config in `/nix/store`
4. See missing config file errors in yazi's debug output

### Expected behaviour

If no yazi user config is provided, `YAZI_CONFIG_HOME` should not be set and yazi should fall back to its normal config discovery logic.

### Screenshots

_No response_

### Relevant log output

```console
Config
    Init             : /nix/store/vkfs1z613niaf64gh19ygcj2vjmnr64b-YAZI_CONFIG_HOME/init.lua (No such file or directory (os error 2))
    Yazi             : /nix/store/vkfs1z613niaf64gh19ygcj2vjmnr64b-YAZI_CONFIG_HOME/yazi.toml (No such file or directory (os error 2))
    Keymap           : /nix/store/vkfs1z613niaf64gh19ygcj2vjmnr64b-YAZI_CONFIG_HOME/keymap.toml (No such file or directory (os error 2))
    Theme            : /nix/store/vkfs1z613niaf64gh19ygcj2vjmnr64b-YAZI_CONFIG_HOME/theme.toml (No such file or directory (os error 2))
    VFS              : /nix/store/vkfs1z613niaf64gh19ygcj2vjmnr64b-YAZI_CONFIG_HOME/vfs.toml (No such file or directory (os error 2))
    Package          : /nix/store/vkfs1z613niaf64gh19ygcj2vjmnr64b-YAZI_CONFIG_HOME/package.toml (No such file or directory (os error 2))
    Dark/light flavor: ArcSwapAny("") / ArcSwapAny("")
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@linsui @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527768
