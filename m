From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: do not add the lib output to the RPATH
Date: Sat, 05 Sep 2026 11:16:40 +0000
Message-ID: <560170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560170
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


buildRustCrate has `outputs = [ "out" "lib" ]` and `outputDev = [ "lib" ]`. The multiple-outputs hook adds `-rpath $lib/lib` to each binary in `$out`. The hook also writes `$out` into `$lib/nix-support/propagated-build-inputs`. The two outputs refer to each other.

No binary loads a file from `$lib/lib`. `patchelf --shrink-rpath` removes the entry in the fixup phase. But the patchelf hook ignores a patchelf failure. After such a failure the entry stays, and the build fails:

    error: cycle detected in build of '...' in the references of output
    'lib' from output 'out'

Each crate that has a library and binaries can show this failure.

`NIX_NO_SELF_RPATH` prevents the entry. The new test builds such a crate with `dontPatchELF`. The test fails without this change.

Also worth noting, `pkgs/stdenv/generic/default.nix` already exports `NIX_NO_SELF_RPATH=1` for Darwin and for non-ELF platforms, so `buildRustCrate` never gets the self-rpath there and this bug is ELF-only.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/560170
base-commit: 6383e72cc9cc821c95f050c884e1e2efbeb59c93
