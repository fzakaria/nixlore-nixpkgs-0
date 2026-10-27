From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/upki: use v4 revocation mirror
Date: Tue, 27 Oct 2026 16:43:02 +0000
Message-ID: <579713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579713
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upki 1.0.0-beta.2 there's been support for reading the v4 clubcard data that has [a specification](https://c2sp.org/upki-revocation@v1.0.0) for its encoding. However, because there were extant pre-1.0 clients using the same mirror, we left v3 clubcards at the root and moved the v4 stuff under `/revocation` for the `upki.rustls.dev` mirror.

The nixpkgs module is configured with a v4 compatible `upki` package, but was overriding [the new default mirror url](https://github.com/rustls/upki/blob/c860a664120027b3a494009fdb7f7e016b3bb846/upki/src/revocation/mod.rs#L341-L344) that had the `/revocation` suffix for one that didn't, meaning `upki fetch` is pulling the older v3 data even though it supports the new format.

This commit switches the default URL to one that will produce the v4 data, allowing inter operation with tools based on the C2SP data spec, resolving issues like https://github.com/cpu/go-upki/issues/10 For users that already have a v3 data cache on disk this won't immediately be converted to v4 unless the manifest timestamp differs from the mirrors. Either forcefully removing the old v3 cache, or waiting for the next mirror update after changing the URL (either manually, or via this PR) should resolve the issue.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579713
base-commit: c4244af2ad27ebaaa8d12c46caf27d4396987571
