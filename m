From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.activation-bashless-closure.toplevel
Date: Mon, 01 Jun 2026 23:43:51 +0000
Message-ID: <526931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526931
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce


- Checkout current version of nixos-unstable or nixos-26.05
- `nix build -f . nixosTests.activation-bashless-closure.toplevel`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/329756063

### Relevant log output

```console
error: builder for '/nix/store/d80p7ph6c79rflbkh5z9fn01cyh2cf4a-nixos-system-nixos-26.11pre-git.drv' failed with exit code 1;
       last 3 log lines:
       > structuredAttrs is enabled
       > System closure /nix/store/vikwjf86kxabqnpb20v42jlfw1jnmsbn-nixos-system-nixos-26.11pre-git contains the following disallowed paths:
       > /nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9
       For full logs, run:
             nix log /nix/store/d80p7ph6c79rflbkh5z9fn01cyh2cf4a-nixos-system-nixos-26.11pre-git.drv
```

### Additional context

In release-26.05 and nixos-unstable the test `nixosTests.activation-bashless-closure.toplevel` and all other tests depending on it are currently failing, as `bash` was introduced into the system configuration.

This failures were most likely introduced with commit [73f9684](https://github.com/NixOS/nixpkgs/commit/74f9684a0a2f74257795a04190d95f9c64e1de01) adding `gnupg` to the path of the `systemd-importd` service pulling in `pinentry-gtk2`, which has multiple transitive dependencies to `mkShellWrapper` and the included `bash` .
The commit was part of PR #509324.


The simplest fix would be disabling the importd service in the bashless profile. 
Not sure if that is suffcient. Other solutions might be 
- replacing the default `pinentry` in the `gnupg` package
- replacing all required `mkShellWrapper` entries with binary wrappers (if reasonably possible

### Full list of broken tests 
- `nixosTests.activation-bashless-closure.toplevel` 
- `nixosTests.activation-bashless-closure.initrd`
- `nixosTests.activation-bashless-closure.machine`

- `nixosTests.allDrivers.activation-bashless-closure.toplevel`
- `nixosTests.allDrivers.activation-bashless-closure.initrd`
- `nixosTests.allDrivers.activation-bashless-closure.machine`

- `nixosTests.activation-bashless-image.x64_64-linux`
- `nixosTests.activation-bashless-image.aarch64-linux`

- `nixosTests.allDrivers.activation-bashless-image-x64_64-linux`
- `nixosTests.allDrivers.activation-bashless-image-aarch64-linux`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-pre20260527-dev_c64fbcb
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/71rd/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/71rd/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/71rd/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/71rd/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/71rd/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/48rr4prbgy6m17s58k1glq209wl0bhwj-lix-2.96.0-dev-pre20260527-dev_c64fbcb/share`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`

### Notify maintainers

Pinging @nikstur as the author of #509324 and maintainer of `nixosTests.activation-bashless-image`


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526931
