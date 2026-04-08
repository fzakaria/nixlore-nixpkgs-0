From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/drupal: config stored in the /config/sync directory is not importable when using a custom package
Date: Wed, 08 Apr 2026 18:33:00 +0000
Message-ID: <508028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508028
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When a user packages their own custom Drupal and tries to plug it into the Drupal service, they will not be able to import the config yamls that come with their source code if their project stores these yamls in a place other then `/sites/default/files`.

This is because that code gets shipped with their code repo, which ends up in `/nix/store`, but the service module expects config yamls to live in `/var/lib/drupal/<hostname>` and never copies those artifacts to this space.

Users could override the `configSyncDir` option in their nix configuration in order to target config that gets added to the `files` directory, but this is not an obvious solution.

Hence, importing existing Drupal yamls that come with your custom package is not possible if your project puts those yamls in a custom location.

### Steps to reproduce

Create a drupal project on your own using ddev.

Set the conifg_sync_directory setting to a custom location like ../config/sync (relative to the webroot), which is a pretty common location.

Export your configuration to this location and push it to a git repo.

Package your Drupal git repo using nix (you can copy the template provided by the drupal.nix package in nixpkgs.

On your nix environment, your Drupal will not be able to find the config that gets shipped with the derivation and, thererore, won't be able to import it.

### Expected behaviour

Ideally, we should copy config into a separate derivation, and then sync it down into the `/var/lib...` target using rsync. We do something sort of similar to this for the `/sites` directory.

Then, the resultant drupal site should be able to both import and, optionally, export configuration to the provided location in `/var`. System administrators will have to be responsible for grabbing the exported files in this location and feeding them back into their project through other means.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/abenbow/.config/nix/nix.conf:/home/abenbow/.config/kdedefaults/nix/nix.conf:/nix/store/wkr439djkh7asbsx1d83q0l3k2gh98jx-plasma-workspace-6.6.3/etc/xdg/nix/nix.conf:/nix/store/jiwq3wv6blg0m3djh0q3zm1r9pwwls1j-kglobalacceld-6.6.3/etc/xdg/nix/nix.conf:/nix/store/ljkzqlp40ga335xafy1h3wr4s07ykn91-baloo-6.24.0/etc/xdg/nix/nix.conf:/home/abenbow/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/abenbow/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/abenbow/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/abenbow/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/abenbow/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yhxr3nnfw197ghny11zj96d2yysdxc6p-lix-2.94.1/share`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/abenbow/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@OulipianSummer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508028
