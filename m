From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] szurubooru: wrap szuru-admin with the required ffmpeg version
Date: Wed, 10 Dec 2025 07:09:03 +0000
Message-ID: <469517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469517
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`szuru-admin --regenerate-thumbnails` requires ffmpeg 4 (c.f. https://github.com/rr-/szurubooru/issues/718). This is currently added to PATH in the systemd service:

https://github.com/NixOS/nixpkgs/blob/0b7b06b46b2e6a4ab77b618f7a08bbe4b598718e/nixos/modules/services/web-apps/szurubooru.nix#L290-L299

However, if you try to run `szuru-admin` via `nix shell nixpkgs#szurubooru.server`, you will probably not have the right ffmpeg on your PATH since the default version is currently 8.

This PR wraps `szuru-admin` by prefixing its PATH with ffmpeg 4. Since Python applications are already wrapped once, this is done with `makeWrapperArgs` to hook into the wrapper already being created.

I tested this with a local installation, building the fixed version, and running
```
env --chdir=/var/lib/szurubooru sudo -u szurubooru $(realpath $PWD/result/bin/szuru-admin) --regenerate-thumbnails
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/469517
base-commit: 647a62f283d59becfb4f337aba258a1b92a12338
