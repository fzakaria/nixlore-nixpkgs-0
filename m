From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh-autocomplete: 26.08.03 -> 26.08.04
Date: Thu, 06 Aug 2026 02:47:46 +0000
Message-ID: <549732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549732
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zsh-autocomplete` 26.08.03 introduced `z-async` as a Git submodule. GitHub's auto-generated source archive omitted the submodule contents, so the Nixpkgs derivation built successfully but the installed plugin failed at runtime with `z-async: function definition file not found` during interactive completion.

Upstream fixed the release artifact in [26.08.04](https://github.com/marlonrichert/zsh-autocomplete/releases/tag/26.08.04) by [vendoring `z-async` as a subtree](https://github.com/marlonrichert/zsh-autocomplete/commit/52ce8176d280d58a4a2af6a829d2266fffae568c), resolving [upstream issue #883](https://github.com/marlonrichert/zsh-autocomplete/issues/883). This updates Nixpkgs to that self-contained release, installs the vendored runtime function, and adds an install check that autoloads and invokes `z-async` so a build-only update cannot miss the runtime dependency again.

This repairs the regression introduced by #548892 without enabling submodule fetching or rewriting Git URLs.

Thi PR was prepared with assistance from Codex (OpenAI GPT-5). I reviewed the implementation.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR: one impacted package, `zsh-autocomplete`, built successfully on `aarch64-darwin`.
- [x] Ran the package's new install check and directly verified the installed `z-async` function can be autoloaded and invoked with `z-async help`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549732
base-commit: ae5a647edea91d18778097d9dea9ce7a8219988c
