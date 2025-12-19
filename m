From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Create bore nixos module
Date: Fri, 19 Dec 2025 11:13:17 +0000
Message-ID: <472353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353
X-GitHub-Login: zSuperx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR creates a NixOS module for `bore`, a TCP tunneling program. More can be read about bore [here](https://github.com/ekzhang/bore). While Bore is already packaged within `nixpkgs` (available at `pkgs.bore-cli`), its functionality can be greatly improved if integrated as a full NixOS module.

This PR creates said module, exposing options like `services.bore.servers` and `services.bore.local`. Each `.<name>` entry within these attribute sets corresponds to a separate systemd service running `bore [local|server] ...`.

As for the checklist below, I have tried running `nixpkgs-review`, but it seems to kill my tmux terminal pane before showing any kind of useful output. I can debug & rerun it if needed for this PR. Additionally, I have not written official NixOS tests for this module yet (since I have yet to learn the necessary syntax for doing so), though I have tested the options thoroughly on my own servers. Writing the tests is something I plan on doing in the coming days (as I figure out how to do so, and also depending on the reception of this PR).

EDIT: I have written NixOS tests and ensured they are passing.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472353
base-commit: bd1ec1e43487f9bda8a4d8da71d70716aad36fca
