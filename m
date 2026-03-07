From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pnpm_10: 10.29.2 -> 10.30.3
Date: Sat, 07 Mar 2026 21:33:17 +0000
Message-ID: <497702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497702
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Release: https://github.com/pnpm/pnpm/releases/tag/v10.31.0~~ reverted as it fails to install for a reverse dependency, `cdxgen`.

Release: https://github.com/pnpm/pnpm/releases/tag/v10.30.3

See https://github.com/NixOS/nixpkgs/pull/488068 for more context, pnpm 10.29.3 causes runtime errors for electron packages.

Closes https://github.com/NixOS/nixpkgs/pull/492822.

----

Updating bumping `electron-builder` dependency of `signal-desktop`, works, but there are many other packages. Let's leave it to a future PR or wait for upstreams to bump it.

~~I tried bumping electron-builder dependency of the signal package, but it fails with the same error at runtime. @diogotcorreia do you have any idea about why this doesn't work, perhaps we need to use a patched nix-build electron or bump other electron related node packages?~~
Oops, the electron-builder is only patched on 26.8.2, and I tried updating it to 26.8.1. On npmjs.org the latest is .1, .2 is marked as next.
After bumping to the correct .2 version, signal desktop works :)

Probably we should first find all the packages that use electron builder first, pin them to pnpm 10.29.2 and later either wait for upstream patch or patch it ourselves (patches can be kinda big which, for many packages it would bloat the nixpkgs tarball).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/497702
base-commit: c1bdac6ef697975afd2b3b497293b8fb42e277f8
