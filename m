From: "joaofelipegalvao" <joaofelipegalvao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tensaku: init at 0.29.0
Date: Mon, 12 Oct 2026 13:40:39 +0000
Message-ID: <573201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573201
X-GitHub-Login: joaofelipegalvao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Tensaku](https://tensaku.dev) is a screenshot annotation tool for Wayland
compositors implementing `wlr-layer-shell` and `wlr-screencopy`. It is a fork
of satty that keeps annotations movable and editable after they are drawn,
and adds scroll capture, a layer panel, image pasting and zoom controls.

Built from source rather than the upstream release tarball. The commit
message records the non-obvious parts of the derivation: why
`rust-toolchain.toml` is removed, what the `ci-release` feature is for, why
`wrapGAppsHook4` is load-bearing beyond the usual wrapping, why
`libxkbcommon` is needed, and why `doCheck` is off.

Packaging assisted by Claude Code (claude-opus-5), as disclosed in the
`Assisted-by:` trailer on both commits. I reviewed the derivation before
submitting and tested it on x86_64-linux: `nixpkgs-review rev HEAD`, running
the resulting binary, and rendering the installed man page. Not tested on
aarch64 — I have no aarch64 hardware.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573201
base-commit: d3674d4ad996e82ccc2134465796f060e8b116b1
