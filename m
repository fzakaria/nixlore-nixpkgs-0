From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] devenv: fix Darwin build
Date: Thu, 05 Nov 2026 11:54:45 +0000
Message-ID: <583589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583589
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Devenv's pinned Nix fork fails to compile on Darwin because two ignored `std::future::get()` results are rejected by `-Werror=unused-result`. Backport [cachix/nix@34f5e582](https://github.com/cachix/nix/commit/34f5e5824de5025c63895ac64457c3a077548fb4), including its related fetcher fix.

Apply the patch to the source before constructing Nix components so their version remains `2.35`, as required by `nix-bindings-rust`'s version parser.

Addresses the devenv channel blocker reported in https://github.com/NixOS/nixpkgs/pull/580394#issuecomment-6651051083.

Validation:

- Before rebasing this patch onto `staging-next`, `nix-build -A devenv -A devenv.tests.version --no-out-link` passed on x86_64-linux with sandboxing enabled. All 281 tests passed, with one existing skip, and the version test passed.
- On this `staging-next` candidate, aarch64-darwin evaluation, `nixfmt --check`, and `git diff --check` pass.
- The rebased candidate has not been built. A Darwin build remains unverified; the local host has no Darwin builder. The build and package-test checkboxes below refer to the rebased candidate and are therefore unchecked.

Automation disclosure: OpenAI Codex (GPT-6) assisted the investigation, implementation, validation, commit message, and PR description. This PR is a draft pending human self-review and Darwin build verification.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/583589
base-commit: ad95966f3e441330a853c06b09399f641583851d
