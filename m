From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bloodhound-ce: init at 8.3.1
Date: Thu, 13 Nov 2025 22:33:15 +0000
Message-ID: <461387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461387
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds [BloodHound Community Edition](https://github.com/SpecterOps/BloodHound), the successor to the [legacy](https://github.com/SpecterOps/BloodHound-Legacy/) version currently [packaged](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bl/bloodhound/package.nix) in nixpkgs.

As for deciding how to package this, I have tried to mostly mirror the upstream [Dockerfile](https://github.com/SpecterOps/BloodHound/blob/v8.3.1/dockerfiles/bloodhound.Dockerfile), including the way the data collectors/ingestors are bundled as well as how sources are filtered in the front- and backend builds.
 Since `lib.fileset` sadly only works with local paths and I couldn't for the life for me figure out how to do this cleanly with `lib.sources`, I've opted to write my own little filter function. Hope that's okay.

When this gets merged, I'm planning to open some followup PRs for Neo4j 4.4 (since BloodHound-CE fails with 5.x) and [RustHound-CE](https://github.com/g0h4n/RustHound-CE), a third-party Active Directory ingestor written in Rust.

If I've made some glaring mistakes in this PR, feel free to scream at me.
This is my first time contributing to nixpkgs, so I'm open for any criticism!

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/461387
base-commit: 3cd2a574e8b848b51b5491b9d0e158cd60b305d4
