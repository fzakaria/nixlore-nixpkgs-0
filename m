From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btop: colour theme resets when older btop is deleted
Date: Mon, 10 Nov 2025 13:45:02 +0000
Message-ID: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When configuring a colour theme in `btop`, the full path to the theme (within the store path of the currently-running `btop` package) gets saved into `~/.config/btop/btop.conf`:

```
#* Name of a btop++/bpytop/bashtop formatted ".theme" file, "Default" and "TTY" for builtin themes.
#* Themes should be placed in "../share/btop/themes" relative to binary or "$HOME/.config/btop/themes"
color_theme = "/nix/store/xsz2pnfqil0a14kai0zn9cmv4fv7jxbv-btop-1.4.5/share/btop/themes/paper.theme"
```

Then, when this store path gets removed and a `btop` with a different store path is installed, the colour theme will be reset back to the default, due to the configured path no longer existing.

### Steps to reproduce

1. Get a `btop` onto your machine.
  Take note of its store path.
2. Start `btop`.
3. m-key -> options -> change "Color theme" to something that isn't "Default" or "TTY".
  The selected theme should now be applied.
4. Close `btop`.
  You can start `btop` again, to double-check that the theme is still applied.
5. Remove the `btop` with the remembered store path from your machine, and get a `btop` with a different store path.
  Removing: Could `nix-store --delete`, or `nix-collect-garbage -d`, or …
  Getting different one: From a different channel, or by `btop.overrideAttrs` and adding smth like a newline to some phase to get a different output path.
6. Start `btop`.
  Observe that the used theme will reset to the default, due to the saved theme path no longer existing.

### Expected behaviour

The colour theme should not reset when the `btop` path changes and the old one is GC'd.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3, NixOS, 25.11 (Xantusia), 25.11pre880095.5e2a59a5b1a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/v9g3jiyip4zqfsmalwzglsl2mn1fjxm2-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zxl9ivn2v7xcrzlf4j036fl6av34zwv9-lix-2.93.3/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos, nixos-25.05-25.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@khaneliman @rmcgibbo @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460344
