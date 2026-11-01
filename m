From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages: Fix and regenerate transitive broken packages
Date: Sun, 01 Nov 2026 13:01:34 +0000
Message-ID: <581743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581743
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the relevant commit description:

> https://github.com/NixOS/nixpkgs/pull/557381 changed the semantics of `config.allowBroken` in a way which broke our override to ignore brokenness of packages.
>
> It has now two problems:
>
>    1. `allowBroken` now (sometimes) affects the `meta.broken` flag of a package which breaks our logic.
>    2. It behaves inconsistent depending on how a package was marked broken.
>
> This commit works around this by not using `allowBroken`. Instead it overrides the logic which converts broken packages to eval errors thus sidestepping both above problems.

This doesn’t feel like the cleanest solution to me, but it reverts the script to its intended logic: Comparing two evals while ignoring brokenness in one of them. It seems to me that `allowBroken` should be fixed or removed, but I am uncertain how.

Sidenote: This reveals that the impact from the pcre removal was a bit bigger than I’d like.

*AI disclaimer*: I have implemented and tested this myself. The idea to override the problem matcher was suggested by an LLM. (I directly asked it whether such a thing exists after @wolfgangwalther speculated about it in https://github.com/NixOS/nixpkgs/pull/581707#issuecomment-6557552810)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581743
base-commit: 0dec4b6e53a77551dc218f7ead7b0fca11bab0ec
