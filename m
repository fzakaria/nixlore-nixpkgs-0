From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] serverless: drop
Date: Sat, 22 Nov 2025 20:57:48 +0000
Message-ID: <464100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464100
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 3.x of Serverless is no longer maintained by Serverless, and has various security vulnerabilities (e.g. GHSA-fjxv-7rqg-78g4, GHSA-c2qf-rxjj-qqgw, GHSA-mh29-5h37-fv8m, and 20 others).

Version 4.x is maintained upstream, but it is now closed-source. We cannot simply switch the license to "unfree" because, although there is a way to download the current release binary from Serverless, it is no longer suitable for packaging in Nixpkgs.

Specifically:
* The only way to download a binary is unversioned, so builds of old versions would either fail, happen to work if it is cached, or would silently build the new version.
* Automatic updates are enabled, and the updates go to your home directory (and the updated binary either does nothing or silently replaces the packaged version in your PATH).

These could be worked around if it were possible to build from source, but it isn't: see serverless/serverless#12761.

In light of all of this, I think this package should be removed.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/464100
base-commit: 983ed3ef92768c35a9739940961a618f0bc382e9
