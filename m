From: "jsngalloway" <jsngalloway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] (chrony) add user and group options to config
Date: Sun, 16 Nov 2025 13:44:56 +0000
Message-ID: <462235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462235
X-GitHub-Login: jsngalloway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds two new options to the `chrony` module: `group` and `user`. By default the behaviour is the same: both user and group are `chrony`, however a user of this module can now specify if they'd like to run it as another, typically already existing, user.

### Why?

The reason folks might want to do this is due to the way chronyd handles refclock sockets.
1. chronyd handles the creation of sockets for refclocks to write to ([chronyd docs](https://chrony-project.org/doc/3.4/chrony.conf.html), see SOCK). These sockets are created as the user `root`. However if another process wants to write to these sockets it must have the permissions for not only the socket (root), but the containing directory (previously always chrony).
2. chrony will run as the user specified with the flag `-u <user>`. chronyd expects the socket directory (by default here `/var/run/chrony` to be owned by the same user. Is a different user owns the directory it will log the error: `Wrong owner of /run/chrony (UID != 61)`

If we put these facts together, then if another process wants to write to a chronyd socket then it's required for chronyd to run as the same user as that other process, this PR allows for that.

Notably, the socket created by chronyd itself is still owned by root, we leave that to the utilizing process to resolve. chronyd has no issues with ownership of this refclock socket changing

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462235
base-commit: 20baacde2494c12e138b44170d1c27c63cc7812b
