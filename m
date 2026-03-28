From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sourcehut.*,nixos/sourcehut,nixosTests.sourcehut: re-add
Date: Sat, 28 Mar 2026 20:43:52 +0000
Message-ID: <504488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504488
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Re-package sourcehut from latest upstream versions. All repositories have recent 2025/2026 commits.
I have bandwidth to maintain them for the foreseeable future.

Packages:
- builds.sr.ht unstable-2026-03-04
- core.sr.ht 0.83.0
- git.sr.ht 0.96.4
- hub.sr.ht 0.27.5
- lists.sr.ht 0.70.4
- man.sr.ht unstable-2026-02-24
- meta.sr.ht 0.87.1
- pages.sr.ht 0.17.12
- paste.sr.ht unstable-2026-01-27
- todo.sr.ht 0.84.2

I picked up from the previous packaging with some changes:
- Single buildGoModule per service (was one per Go binary)
- No modRoot; upstream repos now use a single root go.mod
- hg.sr.ht dropped (upstream repo abandoned since 2019)
- git.sr.ht: dispatch/keys binaries removed, http-clone added
- No core-go-update patches needed (upstream deps are current)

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/504488
base-commit: 1068dc82d8f04134ea66ac378fed58db445e42fa
