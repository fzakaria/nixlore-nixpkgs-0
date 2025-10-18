From: "zenoli" <zenoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/homepage-dashboard: prefix path
Date: Sat, 18 Oct 2025 20:24:09 +0000
Message-ID: <453314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453314
X-GitHub-Login: zenoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `disk` option in the 'resources' widget of homepage-dashboard seems to be broken since 1.5.0 and shows "API Error" instead of the actual disk usage:

https://github.com/user-attachments/assets/f275272c-09ce-4735-96ff-73e6447c64c4

I could pinpoint the issue to `command df not found` messages in the journalctl logs of the service, which is a coreutil that homepage-dashboard needs to parse the disk usage.

~~I think this bug got introduced in v1.5.0 by this change:~~
Edit: It seems this bug got added to v.1.4.6 after v1.4.6 got released (https://github.com/NixOS/nixpkgs/commit/4058df754ee65c3b5105245be75ef31437082288)
 https://github.com/NixOS/nixpkgs/blob/544961dfcce86422ba200ed9a0b00dd4b1486ec5/pkgs/by-name/ho/homepage-dashboard/package.nix#L94

This change overwrites `$PATH`, causing `df` to no longer be found.
By prefixing the path instead, we can preserve implicit dependencies such as `df` that are needed to display disk usage in the resources widget.

Alternatively, we could explicitly add runtime dependencies like `df` to `$PATH`, similar to how `unixtools.ping` is handled in the referenced line above. However, I’m not sure which other binaries would need to be included to make the list complete.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/453314
base-commit: 2d01512fa69cdad66d50172fa6c1e934e3dc68a2
