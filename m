From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] openproject: init at 17.9.1
Date: Wed, 18 Feb 2026 08:36:19 +0000
Message-ID: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the work by @bendlas https://github.com/bendlas/openproject-nix/tree/main

Tested with
```
services.openproject = {
  enable = true;
  secrets.keyBaseFile = "${pkgs.writeText "secret" "3f9b4e6a7c1d2f8a9b0c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5"}";
  settings = {
    OPENPROJECT_HTTPS = false;
    OPENPROJECT_HSTS = false;
  };
};
```
visit http://localhost:6346 (takes some time to boot). default login is user `admin` with password `admin`

ToDo

- [x] update script
- [x] update version
- [ ] add package tests
- [ ] add nixos test
- [ ] fix github ci warnings and errors
- [ ] assert: if database is going to be created locally, DATABASE_URL should be point to local socket
- [ ] database creation: consider DATABASE_URL settings
- [x] should switch to nginx instead of internal assets server
- [x] systemd hardening
- [ ] use systemd loadCredentials
- [ ] see nixos/modules/services/web-apps/dawarich.nix for reference
- [ ] see greenlight package and module for reference

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/491672
base-commit: 9e616ae86a1ced7b553a579472a084b92a73853a
