From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild{,-ng}: profile is set to current even if activation fails
Date: Mon, 25 Aug 2025 17:30:15 +0000
Message-ID: <436826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436826
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The current system profile is indiscriminately set as the current even if the subsequent activation fails.

This is subpar in basically all scenarios (e.g. improper activation script), but especially if/when one's ESP gets full, and then the bootloader install fails. Usually, I advise people to do a prune of their generations, and then attempt to activate again. In this case, we run into a problem: because the current generation was switched, the currently booted system will also be removed from the bootloader (as `nix-collect -d` deletes it from the generations, and then the bootloader script will remove it from the menu)!

(Note that the system closure itself won't actually disappear as `/run/booted-system` and/or `/run/current-system` will be links to them, but this definitely isn't ideal.)

### Steps to reproduce

1. Fill up your `/boot` partition, or cause activation to fail in some other way after a `nixos-rebuild {switch,boot}`
2. `nix-collect-garbage -d`
3. `nixos-rebuild {switch,boot}` again

### Expected behaviour

The profile should only be switched to after activation succeeds (no matter how this is implemented -- e.g. a rollback of the generation would be fine upon activation error if e.g. anything depends on the profile pointer being current)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

To be fair, `nixos-rebuild` does the same thing: https://github.com/NixOS/nixpkgs/blob/520a6994d2960d012dd82a934ce8e6a56eef4855/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L973-L975

I'm just not sure if this is ideal behavior to begin with.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11pre846535.20075955deac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/winter/.config/nix/nix.conf:/nix/store/h7v2v40kqbwyp2dcf30pgx4byqlw71fa-plasma-workspace-6.4.4/etc/xdg/nix/nix.conf:/nix/store/llr1xgc0jxd51b1gynwwa7a31nsc50z3-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/nix/store/wr467h6mhsalyq2niwgvbcggfx03xab2-baloo-6.17.0/etc/xdg/nix/nix.conf:/home/winter/.config/kdedefaults/nix/nix.conf:/nix/store/h7v2v40kqbwyp2dcf30pgx4byqlw71fa-plasma-workspace-6.4.4/etc/xdg/nix/nix.conf:/nix/store/llr1xgc0jxd51b1gynwwa7a31nsc50z3-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/nix/store/wr467h6mhsalyq2niwgvbcggfx03xab2-baloo-6.17.0/etc/xdg/nix/nix.conf:/home/winter/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/winter/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/winter/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/winter/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8gdhn439g1sm3gg4p206qbkb7x3813p3-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436826
