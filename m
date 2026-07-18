From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flatpak: run Fish profile integration only in login shells
Date: Sat, 18 Jul 2026 05:49:52 +0000
Message-ID: <543129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543129
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I had a misfortune of needing to install Flatpak and later noticed that opening a new tmux pane would sometimes print linker warnings such as:
```text
'g_io_module_load': .../gpaste-45.3/lib/libgpaste-2.so: undefined symbol: g_io_module_load
Failed to load module: .../gpaste-45.3/lib/libgpaste-2.so
```
Might be in part caused by some sandboxing I'm doing, but it doesn't seem reasonable for that thing to insert itself into every shell invocation just to insert its desktop icons do XDG dirs somewhere (IIUC).

I had clanker used to debug this and write a patch, but I'm a reasonable human being overseeing it.

Opening as a draft not to forget, will drive it for a day to see if I haven't broke something.

### Summary

Restrict Flatpak's Fish profile integration to login shells. This prevents non-login and non-interactive Fish processes from unnecessarily invoking `flatpak --installations` while preserving initialization for environments inherited from login shells.

### Details

Flatpak ships `profile/flatpak.fish` in its source tarball rather than nixpkgs, so add and apply a downstream patch. The patch documents that Fish sources vendor configuration for every process and guards the integration with `status is-login`; because the script only adjusts `XDG_DATA_DIRS`, descendant shells inherit the initialized value.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543129
base-commit: e2a6999bbf6f09f08de023c7e2e922658d746ca4
