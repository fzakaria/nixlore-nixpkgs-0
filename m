From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] switch-to-configuration-ng: stop removed drop-in template instances
Date: Wed, 22 Apr 2026 11:44:04 +0000
Message-ID: <512360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512360
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out from #216025 by @m1cr0man so it can be reviewed and merged independently of the rest of the RFC108 work.

When a template instance is declared purely via drop-ins (`systemd.services."foo@bar".overrideStrategy = "asDropin"`) and is later removed from the configuration, `switch-to-configuration` does not stop the running instance: it only checks the base template (`foo@.service`), which still exists in both generations.

The first commit teaches `collect_unit_changes` to also inspect `<unit>.d/*.conf` for template instances and stop the instance when its drop-ins disappear (or are masked to `/dev/null`), while leaving manually-started instances of the same template untouched. A NixOS test (`nixosTests.activation-template-dropin`) covers all three cases: removed, changed, and manually started.

The second commit factors the `<unit>.d/*.conf` glob into a helper that escapes glob metacharacters in the path prefix, and applies it to the two pre-existing call sites in `parse_unit` as well.

cc @m1cr0man @jmbaur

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512360
base-commit: a7dcc5e998243ff80f951d14224f358f7c9cc730
