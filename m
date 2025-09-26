From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Fri, 26 Sep 2025 00:20:05 +0000
Message-ID: <446197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supercedes: #290485, #393239
Fixes: #85336

PR originally by @universenox, with requested changes from myself and @Enzime, plus the tests I made in #393239.

Added a guiPasswordFile option to the Syncthing module so that you can set the Syncthing GUI password from a file, i.e. using sops-nix.

Moved the Syncthing tests to their own folder.

Added two tests for setting the GUI password, one for setting a plaintext password, and one using the new guiPasswordFile option. These could in theory be combined into a single test with multiple nodes, but one test per method was easier, even though they do share most of their code. This could be changed if desired.

There is also a check to make sure the plain text version of the password doesn't appear in the final syncthing config but I'm not sure if that is strictly necessary, or if the check works properly. Not sure how to best test that.

To check if the password succeeded I check to see if `This Device` appears on screen, which is a part of the normal Syncthing web interface when you're authenticated. I did notice as well the window title also changes from `(unknown device) | Syncthing` to the hostname of the machine, which is a faster check, but I'm assuming that checking for "This Device" would be more robust? You might also be able to curl or query the config of syncthing via commands instead, which might be a better approach, but I'm not sure how to set that up, and I wanted to check if the web interface was working properly with the password as well, so I'm just using the full xorg session for the test.

CC Syncthing maintainers:
@jokogr @peterhoeg

CC Original PR Reviewers:
@Enzime @bjornfor @leona-ya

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446197
base-commit: c6cf49a05523fe704f74438f80f9dba302f43bdf
