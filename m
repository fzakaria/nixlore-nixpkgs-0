From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] mpm: init at 2026.3
Date: Thu, 02 Apr 2026 22:25:45 +0000
Message-ID: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce [MATLAB Package Manager](https://www.mathworks.com/products/mpm.html) to nixpkgs. Apart from Windows, they only support `x86_64-linux` and `aarch64-darwin`.

Further plans after this package is published:

- Create dependent packages with MATLAB installations
- Create Home Manager MATLAB modules

## Things done

- Built on platform:
  - [x] x86_64-linux (NixOS, Ubuntu)
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] versionCheckHook
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## NixOS Nuances

The executable provided by MathWorks for Linux platforms is a self-extracting binary. It contains a ZIP of binaries and many proprietary dynamic libraries that are not available in nixpkgs. On NixOS, it [causes dynamic linking issues](https://nix.dev/guides/faq#how-to-run-non-nix-executables).

I tried to fix it with `autoPatchelfHook` on files extracted manually with `binwalk`, but again, I'd have to work around both the unclear self-extracting logic and who knows how many of their dynamic libraries.

Instead, I decided to package the binary for Linux platforms as is but wrapped with [buildFHSEnv](https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments).

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## Context of Previous Reviews

- https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4231691451
- https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4232693156
- https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4112510698 (also see my comments below the summary)
- `nixpkgs-review` reports:
  - [macOS](https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4276080226)
  - [NixOS/Ubuntu](https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4276082495)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506150
base-commit: fa9579f557f81075f358f345fa8e519fa3a6b64b
