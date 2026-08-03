From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] makeSetupHook: support `__structuredAttrs`
Date: Mon, 03 Aug 2026 07:57:10 +0000
Message-ID: <548713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for `__structuredAttrs` in `makeSetupHook`.

Despite what the existing TODO suggested, I thought it might be better to build the argument list of substitutions for `substitute` directly from `substitutions`, limiting substitutions not to rely on anything from `env`.

Note that I added `name`, `pname`, `version` and `system` to the list to make the behaviour similar to `substituteAll`. However I'm not sure that the reasoning behind this list of defaults makes sense anymore. If someone is going to manually go over and edit the hooks to enable `__structuredAttrs` anyway, it might be good to decide whether these substitutions should be explicitly listed or not before anyone starts doing those edits. Here's the comment in `_allFlags` for context:

https://github.com/NixOS/nixpkgs/blob/85fb1d96d97bd43a6ff288dc3d2e913743152b7b/pkgs/stdenv/generic/setup.sh#L1131-L1139

I enabled `__structuredAttrs` for `versionCheckHook` and `udevCheckHook` just to make sure it works as expected.

## Things done

- Built on platform:
  - [X] x86_64-linux (built `versionCheckHook` and `udevCheckHook`)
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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548713
base-commit: d0ece03616741c4594d1892b27cc11cfee879418
