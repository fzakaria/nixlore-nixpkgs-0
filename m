From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] formats.nixConf: clarify & refactor list support
Date: Sun, 23 Aug 2026 00:02:13 +0000
Message-ID: <555552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555552
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started working on this PR after reading this comment from the original PR #440438 which states that:

https://github.com/NixOS/nixpkgs/blob/6a67cb2c6aae565f5fc9b5a43f6d0802a1260e7f/pkgs/pkgs-lib/formats.nix#L873

While not being completely wrong (see e.g. [`builders`](https://nix.dev/manual/nix/2.33/command-ref/conf-file.html#conf-builders)), the comment is not correct in terms of the implementation of nixConf. The comment suggests looking into the `nix.settings.*` options, but in the whole `nixos/modules/config/nix.nix` file there is no indication of a special handling for list values. Instead, list values are currently "silently" handled by `isConvertibleWithToString` & `toString`.

This commit makes this silent behavior more explicit by updating the comments on nixConf & extending its type to allow lists as well.

And as then the type from nixConf now looked similar to the semanticConfType of the nix module, I removed semanticConfType in favor of nixConf.type, moving the human-friendly type description to nixConf to reduce further code duplication.

I decided for making the list support of nixConf explicit because:
- removing the list support would require more changes in the current implementation, therefore might be backwards-incompatible
- most Nix options with list type support space as separator, so this is a sane fallback
- special behavior for certain options can still be implemented in the module system of `nix.settings` if required (or replaced by an alternative like `nix.buildMachines`)

@KiaraGrouwstra in case I missed something interpreting your comment in your PR, feel free to comment

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555552
base-commit: 83711317bd1d1c2cc2a6dfc8a9f810c97835b506
