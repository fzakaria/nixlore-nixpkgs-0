From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/borgbackup: add randomizedDelaySec option
Date: Fri, 27 Feb 2026 17:06:57 +0000
Message-ID: <494875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494875
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    nixos/borgbackup: add randomizedDelaySec option

    Add a services.borgbackup.jobs.<name>.randomizedDelaySec option to
    mitigate the thundering herd problem when abstracting several
    repositories and distributing workloads by generating static
    services.borgbackup.jobs.<name>.startAt values is undesired.

 nixos/modules/services/backup/borgbackup.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
```
This has been tested locally in my NixOS configuration.

The implementation is strongly inspired by existing `randomizedDelaySec` patterns:
```console
$ rg --after-context 10 'randomizedDelaySec ='
nixos/modules/virtualisation/docker.nix:      randomizedDelaySec = mkOption {
nixos/modules/virtualisation/docker.nix-        default = "0";
nixos/modules/virtualisation/docker.nix-        type = types.singleLineStr;
nixos/modules/virtualisation/docker.nix-        example = "45min";
nixos/modules/virtualisation/docker.nix-        description = ''
nixos/modules/virtualisation/docker.nix-          Add a randomized delay before each auto prune.
nixos/modules/virtualisation/docker.nix-          The delay will be chosen between zero and this value.
nixos/modules/virtualisation/docker.nix-          This value must be a time span in the format specified by
nixos/modules/virtualisation/docker.nix-          {manpage}`systemd.time(7)`
nixos/modules/virtualisation/docker.nix-        '';
nixos/modules/virtualisation/docker.nix-      };
--
nixos/modules/tasks/auto-upgrade.nix:      randomizedDelaySec = lib.mkOption {
nixos/modules/tasks/auto-upgrade.nix-        default = "0";
nixos/modules/tasks/auto-upgrade.nix-        type = lib.types.str;
nixos/modules/tasks/auto-upgrade.nix-        example = "45min";
nixos/modules/tasks/auto-upgrade.nix-        description = ''
nixos/modules/tasks/auto-upgrade.nix-          Add a randomized delay before each automatic upgrade.
nixos/modules/tasks/auto-upgrade.nix-          The delay will be chosen between zero and this value.
nixos/modules/tasks/auto-upgrade.nix-          This value must be a time span in the format specified by
nixos/modules/tasks/auto-upgrade.nix-          {manpage}`systemd.time(7)`
nixos/modules/tasks/auto-upgrade.nix-        '';
nixos/modules/tasks/auto-upgrade.nix-      };
--
nixos/modules/tasks/filesystems/zfs.nix:      randomizedDelaySec = lib.mkOption {
nixos/modules/tasks/filesystems/zfs.nix-        default = "6h";
nixos/modules/tasks/filesystems/zfs.nix-        type = lib.types.str;
nixos/modules/tasks/filesystems/zfs.nix-        example = "12h";
nixos/modules/tasks/filesystems/zfs.nix-        description = ''
nixos/modules/tasks/filesystems/zfs.nix-          Add a randomized delay before each ZFS trim.
nixos/modules/tasks/filesystems/zfs.nix-          The delay will be chosen between zero and this value.
nixos/modules/tasks/filesystems/zfs.nix-          This value must be a time span in the format specified by
nixos/modules/tasks/filesystems/zfs.nix-          {manpage}`systemd.time(7)`
nixos/modules/tasks/filesystems/zfs.nix-        '';
nixos/modules/tasks/filesystems/zfs.nix-      };
--
nixos/modules/tasks/filesystems/zfs.nix:      randomizedDelaySec = lib.mkOption {
nixos/modules/tasks/filesystems/zfs.nix-        default = "6h";
nixos/modules/tasks/filesystems/zfs.nix-        type = lib.types.str;
nixos/modules/tasks/filesystems/zfs.nix-        example = "12h";
nixos/modules/tasks/filesystems/zfs.nix-        description = ''
nixos/modules/tasks/filesystems/zfs.nix-          Add a randomized delay before each ZFS autoscrub.
nixos/modules/tasks/filesystems/zfs.nix-          The delay will be chosen between zero and this value.
nixos/modules/tasks/filesystems/zfs.nix-          This value must be a time span in the format specified by
nixos/modules/tasks/filesystems/zfs.nix-          {manpage}`systemd.time(7)`
nixos/modules/tasks/filesystems/zfs.nix-        '';
nixos/modules/tasks/filesystems/zfs.nix-      };
--
nixos/modules/services/misc/nix-optimise.nix:      randomizedDelaySec = lib.mkOption {
nixos/modules/services/misc/nix-optimise.nix-        default = "1800";
nixos/modules/services/misc/nix-optimise.nix-        type = lib.types.singleLineStr;
nixos/modules/services/misc/nix-optimise.nix-        example = "45min";
nixos/modules/services/misc/nix-optimise.nix-        description = ''
nixos/modules/services/misc/nix-optimise.nix-          Add a randomized delay before the optimizer will run.
nixos/modules/services/misc/nix-optimise.nix-          The delay will be chosen between zero and this value.
nixos/modules/services/misc/nix-optimise.nix-          This value must be a time span in the format specified by
nixos/modules/services/misc/nix-optimise.nix-          {manpage}`systemd.time(7)`
nixos/modules/services/misc/nix-optimise.nix-        '';
nixos/modules/services/misc/nix-optimise.nix-      };
--
nixos/modules/services/misc/nix-gc.nix:      randomizedDelaySec = lib.mkOption {
nixos/modules/services/misc/nix-gc.nix-        default = "0";
nixos/modules/services/misc/nix-gc.nix-        type = lib.types.singleLineStr;
nixos/modules/services/misc/nix-gc.nix-        example = "45min";
nixos/modules/services/misc/nix-gc.nix-        description = ''
nixos/modules/services/misc/nix-gc.nix-          Add a randomized delay before each garbage collection.
nixos/modules/services/misc/nix-gc.nix-          The delay will be chosen between zero and this value.
nixos/modules/services/misc/nix-gc.nix-          This value must be a time span in the format specified by
nixos/modules/services/misc/nix-gc.nix-          {manpage}`systemd.time(7)`
nixos/modules/services/misc/nix-gc.nix-        '';
nixos/modules/services/misc/nix-gc.nix-      };
```
CC: @Scrumplex, @dotlambda

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494875
base-commit: dbd5b7af3e5b9382e291662d18d6eb9dd5f24ccb
