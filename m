From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Wed, 27 Aug 2025 20:42:47 +0000
Message-ID: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `RuntimeDirectory` to `anubis/<instance name>`.
At the moment each instance of `services.anubis` is using `RuntimeDirectory = "anubis"`.
This prevents to run multiple instances listening on unix sockets.

A temporary fix is to overwrite `RuntimeDirectory` per instance, for example:
```nix
  systemd.services."<instance 1>".serviceConfig = {
    RuntimeDirectory = lib.mkForce "anubis-<instance 1>";
  };
  systemd.services."<instance 2>".serviceConfig = {
    RuntimeDirectory = lib.mkForce "anubis-<instance 2>";
  };
```
With this fix, `RuntimeDirectory` is now `anubis/anubis-<instance name>` (or `anubis/anubis` when the instance name is empty).
For backward compatibility when a single instance uses unix sockets which are not using the new runtime directory prefix, `RuntimeDirectory` is preserved as `anubis`.

New checks:

- `nixos-rebuild` logs a warning for the user to migrate their `BIND` and `METRICS_BIND` accordingly.
- `nixos-rebuild` asserts `BIND` and `METRICS_BIND` are located in the runtime directory of their instance.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/437667
base-commit: 0f75eda242322c757743f867de8e3dad7315efd2
