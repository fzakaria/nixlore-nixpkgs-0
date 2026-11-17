From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snapper: fix path of btrfs program
Date: Tue, 17 Nov 2026 10:37:33 +0000
Message-ID: <589454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589454
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configure.ac` looks up the btrfs program with `AC_PATH_PROG([BTRFS_BIN], [btrfs], [/usr/sbin/btrfs])`.
With `strictDeps = true` and `btrfs-progs` only in `buildInputs`, btrfs is not in `PATH` at configure time, so the fallback `/usr/sbin/btrfs` was compiled in.
The build log on master shows `checking for btrfs... /usr/sbin/btrfs`.

`snbk` and `systemd-helper` execute `BTRFS_BIN`.
On NixOS that path does not exist, so `snbk transfer` always fails with exit status 127, and so does the `snapper-backup.service` shipped in the package (which is not enabled by the NixOS module) when it is wired up.

This PR passes `BTRFS_BIN` explicitly, in the same way as `DIFFBIN` and `RMBIN`.
With this change the build log shows `checking for btrfs... /nix/store/...-btrfs-progs-7.3/bin/btrfs`.

`BTRFS_BIN` is also the default of the `target-btrfs-bin` backup config option, so that default changes from `/usr/sbin/btrfs` to the store path as well.
For the `local` target mode this is what makes the default work on NixOS.
For the `ssh-push` target mode `target-btrfs-bin` is the btrfs path on the remote host, so it has to be set unless the remote host has the same store path.
On NixOS this is not a regression, because the source side always runs `BTRFS_BIN` locally and no backup config worked before this change.
It is a behavior change for snapper installed with Nix on other distributions that provide `/usr/sbin/btrfs`: `ssh-push` configs that relied on the default now need to set `target-btrfs-bin`.

I have been using the same change as an overlay on my NixOS machines to make `snapper-backup.service` work.

This PR, including this description, was prepared with the help of Claude Code (claude-fable-5-2).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (emulated with binfmt on x86_64-linux)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    - `nixpkgs-review rev HEAD` on x86_64-linux: `btrfs-assistant`, `snapper` and `snapper-gui` built.
  - [x] `snbk transfer` in an ad hoc NixOS VM test with two btrfs disks and a `local` target backup config.
    - With this change the transfer succeeds and the file shows up in the target snapshot.
    - Without it: `command "/usr/sbin/btrfs subvolume show -- /home/.snapshots/1/snapshot" not found`.
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589454
base-commit: 54d9b7579c6e5f2e4f6b93936083e6864c613a90
