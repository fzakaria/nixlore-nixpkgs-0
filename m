From: "royce-c" <royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/chrony: fix chrony key file permissions warning
Date: Fri, 13 Feb 2026 01:23:02 +0000
Message-ID: <489979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489979
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes the owner of chrony.keys to root to prevent the chronyd user from having write access. This prevents the warning: `having write access to /var/lib/chrony/chrony.keys`. The warning is logged when chrony "has (unnecessary) write access to the files containing symmetric and server NTS keys" https://gitlab.com/chrony/chrony/-/commit/883b0dde946105e0910456a0bebb24d57fecb0fc.

The docs recommend the chrony deamon user only having read access to the keyfile [https://chrony-project.org/doc/4.8/chrony.conf.html#keyfile](https://chrony-project.org/doc/4.0/chrony.conf.html#keyfile). The chronyc keygen command only prints keys to be added manually so the chrony user doesn’t need write access [https://chrony-project.org/doc/4.8/chronyc.html#keygen](https://chrony-project.org/doc/4.0/chronyc.html#keygen).

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489979
base-commit: 4d3c76c4d36c76772d2da8bc88ab58e6c8262ef9
