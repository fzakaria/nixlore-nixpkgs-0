From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix(actual): enable custom directories and users
Date: Fri, 17 Oct 2025 15:34:27 +0000
Message-ID: <452962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452962
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, `services.actual.settings` advertised that users could configure all server options as documented in [the Actual Budget documentation](https://actualbudget.org/docs/config/) but in practice this was not true.

Even though the attribute description suggested that the following should work:
```nix
  services.actual = {
    enable = true;
    settings = {
      dataDir = "/home/pablo/actual";
      serverFiles = "/home/pablo/actual/server-files";
      userFiles = "/home/pablo/actual/user-files";
    };
  };

```
The service implementation used several hardening fields that prevented dataDir and related options from actually taking effect.

This change fixes that behavior and adds support for customizing the user and group under which the Actual server runs (and disabling the hardening options only if necessary).

With this patch, configurations like the following now work as expected:
```nix
  services.actual = {
    enable = true;
    settings = {
      port = 5006;
      hostname = "127.0.0.1";
      user = "pablo";
      group = "users";
      dataDir = "/home/pablo/actual";
      serverFiles = "/home/pablo/actual/server-files";
      userFiles = "/home/pablo/actual/user-files";
    };
  };
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452962
base-commit: 23d99b2df32a5ccf630705484238855b83a4b69d
