From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Sun, 06 Sep 2026 16:07:40 +0000
Message-ID: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #559716 (`unsloth-desktop: init at 0.1.804-beta`, merged). This PR makes four changes to the package:

- **add updateScript** — wired to the `unsloth-desktop-unwrapped` subpackage via `attrPath`, because the top-level `buildFHSEnv` derivation has no `src` for nix-update to work with. Uses `--version=unstable` since upstream only publishes `X.Y.Z-beta` tags, which nix-update's stable-version filter rejects.
- **0.1.804-beta -> 0.1.806-beta** — performed with `nix-update --version=unstable unsloth-desktop.unsloth-desktop-unwrapped`.
- **add gcc to the FHS environment** — Triton JIT-compiles training kernels at runtime and needs a C compiler (read from the `CC` env var or `PATH`); without one, QLoRA training fails with `Failed to find C compiler`. The upstream installer relies on apt-installed gcc outside NixOS.
- **add pciutils to the FHS environment** — the app's runtime installer resolves AMD GPU gfx targets via a `lspci` name lookup; without it, AMD hosts silently fall back to CPU-only torch.

Verified on NixOS x86_64-linux: built the package, launched it, and ran a QLoRA fine-tune of `unsloth/Llama-3.2-3B-Instruct-bnb-4bit` end-to-end — training previously failed at the Triton compile step (`Failed to find C compiler`) and now completes. The package is a `pkgs/by-name` leaf with zero reverse dependencies.

Changelog: <https://github.com/unslothai/unsloth/releases/tag/v0.1.806-beta>

**AI disclosure**: this contribution was prepared with LLM assistance (opencode CLI, model glm-5.3-flash), per the [automation/AI policy]; the updateScript, gcc and pciutils commits carry the required `Assisted-by:` trailers. I reviewed all changes and verified the package on NixOS x86_64-linux: build, launch, and an end-to-end QLoRA training run that previously failed at the Triton compile step.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/560589
base-commit: 216fc99e6d9cfdf6e5a8e21f2cfe20428550a117
