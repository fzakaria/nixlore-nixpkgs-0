From: "Dillonb" <Dillonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bicep: 0.36.177 -> 0.39.26
Date: Wed, 10 Dec 2025 06:00:57 +0000
Message-ID: <469509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469509
X-GitHub-Login: Dillonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update bicep to latest. The upstream bug - https://github.com/grpc/grpc/issues/38538 - that I ran into last time is still a blocker (on aarch64-linux only), so I had to update the patch to downgrade Grpc.Tools to the last working version. Because it's now a few major versions out of date, I made sure to build and test on all platforms. x86_64-linux, aarch64-linux, and aarch64-darwin I tested natively, and x86_64-darwin I tested through Rosetta as I don't have access to x64 Apple hardware.

I tested by building the [webapp-basic-linux](https://github.com/Azure/azure-quickstart-templates/tree/master/quickstarts/microsoft.web/webapp-basic-linux) sample from Microsoft, which worked on all four platforms.

From the [changelog](https://github.com/Azure/bicep/releases), there was only one minor breaking change since the last update in version [0.37.4](https://github.com/Azure/bicep/releases/tag/v0.37.4), not sure it's worth calling out.

I also noticed that the mono dependency was no longer needed, and because of that the package's tests can now be run on all platforms, so I went ahead and took care of that as well.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/469509
base-commit: cd1567723242b1815ee2c85d4653891708b43b6a
