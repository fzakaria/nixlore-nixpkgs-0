From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pocket-id: 1.16.0 -> 2.1.0
Date: Thu, 08 Jan 2026 01:02:47 +0000
Message-ID: <477919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477919
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Releases:
- https://github.com/pocket-id/pocket-id/releases/tag/v2.0.0: [breaking changes](https://pocket-id.org/docs/setup/major-releases/migrate-v2)
- https://github.com/pocket-id/pocket-id/releases/tag/v2.0.1
- https://github.com/pocket-id/pocket-id/releases/tag/v2.0.2
- https://github.com/pocket-id/pocket-id/releases/tag/v2.1.0

Closes https://github.com/NixOS/nixpkgs/pull/476394.

~~I'll test it soon on our server.~~ Done

My reason for adding a `credentials` option is it has a nicer interface than `environmentFile`. I think we should keep both options and let the user choose, for example `environmentFile` could be easier to use with agenix as everything is in one file, but `credentials` is slightly better with sops-nix.
In the future we can also add warnings/assertions for deprecated credentials. If we didn't already have `environmentFile`, adding an assert for `credentials.ENCRYPTION_KEY` not being set would definitely save people some painful minutes when they realize pocket-id is failing (assuming they didn't set this already and weren't notified of the breaking changes).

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/477919
base-commit: a604b9d62f7245f4568f8c12e95c7a5cc05139ec
