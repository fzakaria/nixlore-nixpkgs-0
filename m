From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qlever: init at 0.5.46
Date: Tue, 21 Apr 2026 16:02:28 +0000
Message-ID: <512128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512128
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work done as part of the [Nix@NGI packaging effort](https://nixos.org/community/teams/ngi/) of the [QLever](https://nlnet.nl/project/QLever-similarity) graph database (tracked in https://github.com/ngi-nix/projects/issues/173).

Closes https://github.com/ngi-nix/projects/issues/1398
Closes https://github.com/ngi-nix/projects/issues/1397

Tested with the [quickstart example](https://docs.qlever.dev/quickstart/#using-qlever):
```shellSession
$ nix shell github:eljamm/nixpkgs/init/qlever#qlever github:eljamm/nixpkgs/init/qlever#qlever-control

$ qlever setup-config olympics --system native
$ qlever get-data
$ qlever index
$ qlever start
$ qlever query
$ qlever ui

# cleanup
$ qlever stop --name Qleverfile
$ pkill qlever-server
$ docker stop qlever.ui.olympics
$ docker rm qlever.ui.olympics
```
https://github.com/user-attachments/assets/522acd57-462d-4ef2-827a-3a7fdc79d141

**PS:** for transparency, this PR has been assisted by LLMs, especially in the update script, but everything has been extensively reviewed and tested manually.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512128
base-commit: ed95a6bec3c1ebf91eed550c0fb3ec4d93d5a473
