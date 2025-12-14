From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fcitx5: Bug referencing Qt5 package (libsForQt5.fcitx5-with-addons does not exist)
Date: Sun, 14 Dec 2025 18:45:43 +0000
Message-ID: <470817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470817
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

In `nixos/modules/i18n/input-method/fcitx5.nix`, the Qt5 variant of fcitx5 is referenced as `libsForQt5.fcitx5-with-addons`, but this attribute does not exist. As a result, when plasma6Support is set to false, package resolution for fcitx5 fails.

Relevant section (as of 2024-12-14, commit 11cb3517b3af6af300dd6c055aeda73c9bf52c48):
```nix
  fcitx5Package =
    if cfg.plasma6Support then
      pkgs.qt6Packages.fcitx5-with-addons.override { inherit (cfg) addons; }
    else
      pkgs.libsForQt5.fcitx5-with-addons.override { inherit (cfg) addons; };
```

Since `pkgs.libsForQt5.fcitx5-with-addons` does not exist, this causes an error with nixos-rebuild and similar operations.

### Steps to reproduce

1. Enable fcitx5 with `services.desktopManager.plasma6.enable = false`.
2. Run the system rebuild (e.g., `nixos-rebuild switch`).
3. Package resolution fails with an error.

### Expected behaviour

The Qt5 fcitx5 addon package should resolve and install correctly. The relevant code should reference an existing package (e.g., `pkgs.fcitx5-with-addons`).

### Screenshots

_No response_

### Relevant log output

```console
> Building NixOS configuration
fetching git input 'git+file:///etc/dotfiles'
warning: Git tree '/etc/dotfiles' is dirty
error:
       … while calling the 'head' builtin
         at /nix/store/qzm4sksyx1q1g872xxkr1160hhqlk9nm-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/qzm4sksyx1q1g872xxkr1160hhqlk9nm-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'fcitx5-with-addons' missing
       at /nix/store/j9vi4cb7v9g8bsvwxz2v26gxhypr1isr-source/modules/i18n/input-method/fcitx5.nix:19:19:
           18|         type = lib.types.package;
           19|         default = pkgs.libsForQt5.fcitx5-with-addons;
             |                   ^
           20|         example = lib.literalExpression "pkgs.kdePackages.fcitx5-with-addons";
┏━ 1 Errors:
┃ error:
┃        … while calling the 'head' builtin
┃          at /nix/store/qzm4sksyx1q1g872xxkr1160hhqlk9nm-source/lib/attrsets.nix:1696:13:
┃          1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
┃          1696|             head values
┃              |             ^
┃          1697|           else
┃
┃        … while evaluating the attribute 'value'
┃          at /nix/store/qzm4sksyx1q1g872xxkr1160hhqlk9nm-source/lib/modules.nix:1118:7:
┃          1117|     // {
┃          1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |       ^
┃          1119|       inherit (res.defsFinal') highestPrio;
┃
┃        (stack trace truncated; use '--show-trace' to show the full trace)
┃
┃        error: attribute 'fcitx5-with-addons' missing
┃        at /nix/store/j9vi4cb7v9g8bsvwxz2v26gxhypr1isr-source/modules/i18n/input-method/fcitx5.nix:19:19:
┃            18|         type = lib.types.package;
┃            19|         default = pkgs.libsForQt5.fcitx5-with-addons;
┃              |                   ^
┃            20|         example = lib.literalExpression "pkgs.kdePackages.fcitx5-with-addons";
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 03:31:14 after 9s
Error:
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:217
```

### Additional context

Reference: https://github.com/NixOS/nixpkgs/blob/11cb3517b3af6af300dd6c055aeda73c9bf52c48/nixos/modules/i18n/input-method/fcitx5.nix

The attribute `libsForQt5.fcitx5-with-addons` does not exist in `pkgs` nor in `libsForQt5`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250523.11cb351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sei40kr/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sei40kr/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sei40kr/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sei40kr/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wb91j9c6gm6fqn30jxc4jf2nfs4mb4s8-lix-2.91.1/share`
 - nixpkgs: `/nix/store/5j5y90a6m6jssvg2xybf86xgkjfa4zab-source`

### Notify maintainers

@poscat0x04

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470817
