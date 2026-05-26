From: "kinnrai" <kinnrai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Tue, 26 May 2026 15:35:45 +0000
Message-ID: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds Darwin wheel packaging for [MLX](https://github.com/ml-explore/mlx).

It introduces:

- `python3Packages.mlx-bin`
- `python3Packages.mlx-metal`

`mlx-bin` packages the upstream `mlx` wheel for Apple silicon, and `mlx-metal` packages the companion `mlx_metal` wheel used by the `mlx` wheel at runtime.

I started working on packaging [oMLX](https://github.com/jundot/omlx) for nixpkgs, and while testing it I found that using the current source-built `mlx` on Darwin makes inference so slow that the service is close to unusable in practice. Looking into it, I found that the current nixpkgs build of `mlx` disables Metal support on Darwin, because building the Metal kernels requires Apple's `metal` command-line tool, which is not available as a normal pure build dependency in nixpkgs. As a result, the current source build cannot provide the upstream Metal-backed runtime on macOS.

If this approach looks reasonable, may I ask whether `mlx-bin` would also be a suitable default for `mlx` on Darwin in a follow-up change?

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524484
base-commit: 13da634cb61b95a1877ef0abf66d7358b4a8d25c
