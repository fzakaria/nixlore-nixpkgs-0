From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Fri, 10 Apr 2026 13:04:49 +0000
Message-ID: <508608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~**Stacked on #510342, the first four commits belong to that PR. Review only the last two commits here.**~~

Wire the existing `users.users.<name>.{autoSubUidGidRange,subUidRanges,subGidRanges}` options into userborn so it writes `/etc/subuid` and `/etc/subgid`, and handle the resulting files alongside `passwd`/`group`/`shadow`.
When `passwordFilesLocation != /etc` the subid files are bind-mounted (not symlinked) because `newuidmap` opens them with `O_NOFOLLOW`, this includes the immutable /etc case, where empty placeholder files are baked into the /etc image as mount points.

The `userborn-import-legacy` service from #510342 is extended to also seed the subid files from `/var/lib/nixos/auto-subuid-map` on the first boot after switching from `update-users-groups.pl`, so existing auto allocations survive the migration.

~~This previously introduced a separate `nixos-subids` tool. That allocator has since been upstreamed into userborn itself (https://github.com/nikstur/userborn/pull/48) and is part of the userborn 1.0.0 release.~~

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508608
base-commit: b0554ba90cc9bb3cfb9561800c85a588127b6cd4
