From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] fetchPnpmDeps: to extendMkDerivation, structuredAttrs, pname & version
Date: Thu, 05 Feb 2026 22:16:33 +0000
Message-ID: <487443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Recommend reviewing by-commit.

1. Move the builder to its own file so the view isn't so cluttered
2. Make a change to `extendMkDerivation`
3. Several clean-ups
~~4. Use pname rather than name so that when people inherit pname and version it does something.~~ Removed so that FODs don't need to be rebuilt
5. Use `structuredAttrs` rather than `toString` & `escapeShellArgs`
6. Enforce SRI hashes only.
7. Allow hash to be overriden. This is needed because Umami does it.

Tested with a few packages that use more 'advanced' features of this fetch:

You can test by running, for example, `nix build -f. oxfmt.pnpmDeps --rebuild`

- oxfmt
   Uses `prePnpmInstall`
- vikunja-desktop
   Uses `pnpmInstallFlags`
- astro-language-server
   Uses `pnpmWorkspaces` and `prePnpmInstall`
- Umami
   Overrides a package's `pnpmDeps`

And they built fine. I did have to fix up Umami though.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/487443
base-commit: 60dbab5d04ffce502b6cfb21a89c2d2fb2c3deb3
