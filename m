From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bogofilter: split into bogofilter-db and bogofilter-sqlite; fix bogoupgrade
Date: Tue, 03 Feb 2026 21:36:44 +0000
Message-ID: <486691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the `bogofilter` package into `bogofilter-db` and `bogofilter-sqlite`, aliasing `bogofilter` to `bogofilter-db`. Users may also build with any of the supported databases (`kyotocabinet`, `lmdb`, `sqlite`, or `db`) by passing their preferred database as an override.

The next release (1.3.0) will switch to the sqlite backend by default so splitting now:

1. Gives users a chance to upgrade at their leisure before the default switches.
2. Gives users a way to explicitly stick with Berkeley DB (by switching to `bogofilter-db`.

For context, see the 1.3.0.rc1 [release announcement](https://www.bogofilter.org/pipermail/bogofilter-announce/2025/000191.html).

Additionally, this PR fixes bogoupgrade by adding a dependency on `perl`. It also _removes_ `bogoupgrade` from non-Berkley DB builds because it only supports upgrading Berkley DB databases.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/486691
base-commit: 2d23c38dec302341c41b347316fee5e9478b7a30
