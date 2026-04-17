From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/shadow: use file capabilities for newuidmap/newgidmap
Date: Fri, 17 Apr 2026 09:09:12 +0000
Message-ID: <510829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510829
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing a multi-line `/proc/<pid>/[ug]id_map` only requires `CAP_SETUID`/`CAP_SETGID` over the parent user namespace, not full root. shadow's own `--with-fcaps` install mode (shadow-maint/shadow@70971457b761) sets exactly `cap_setuid+ep` / `cap_setgid+ep`, and Arch, Fedora and Debian have shipped these binaries with file capabilities instead of setuid for years.

The setuid variant already drops to the same single capability before the `uid_map` write (see `lib/idmapping.c`), so the privilege at the point attacker-controlled data reaches the kernel is unchanged. The reduction is in the startup window: with file capabilities the process never has euid 0 and never holds the full capability set during NSS lookups, `/etc/subuid` parsing and `/proc/<pid>` opening.

The only functional difference is that mapping host uid 0 into a child namespace additionally needs `CAP_SETFCAP`, which the setuid path got implicitly. NixOS never puts uid 0 into auto-allocated subuid ranges, and granting it manually is a deliberate root-equivalent configuration; the release notes document the override for that case.

`nixosTests.shadow`, `nixosTests.podman` and `nixosTests.docker-rootless` pass on x86_64-linux; the latter two exercise `newuidmap`/`newgidmap` via rootless containers.

Supersedes #461172.

CC: @howtonotwin

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
    - `nixosTests.shadow`
    - `nixosTests.podman` (exercises rootless containers → `newuidmap`/`newgidmap`)
    - `nixosTests.docker-rootless` (same)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510829
base-commit: bbb5a121dcccc2f6f945c6c3ef3cbf7a939116c8
