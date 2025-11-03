From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpi-imager
Date: Mon, 03 Nov 2025 17:27:48 +0000
Message-ID: <458166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458166
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

The build fails from main too, so it should be fairly easy to reproduce.
```sh
nix-build -A rpi-imager
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rpi-imager.x86_64-linux/all

### Relevant log output

```console
CMake Error at /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/lib/cmake/Qt6Core/Qt6CoreMacros.cmake:1146 (get_property):
  get_property could not find TARGET rpi-imager.  Perhaps it has not yet been
  created.
Call Stack (most recent call first):
  /nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0/lib/cmake/Qt6LinguistTools/Qt6LinguistToolsMacros.cmake:321 (_qt_internal_get_target_autogen_build_dir)
  /nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0/lib/cmake/Qt6LinguistTools/Qt6LinguistToolsMacros.cmake:976 (qt6_add_lupdate)
  CMakeLists.txt:667 (qt_add_lupdate)
```

### Additional context

Maybe this could be fixed by merging https://github.com/NixOS/nixpkgs/pull/454282, however this is still a draft.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.05 (Warbler), 25.05.20251027.daf6dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/clement/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/clement/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/clement/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/clement/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/clement/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/sfhcagdaki7lkd8kdwxjd2yhd639nn6a-lix-2.93.3/share`
 - nixpkgs: `/nix/store/l6dvcwx15645vi6dj9i8b3h7w4dzai0p-source`

### Notify maintainers

@ymarkus @anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458166
