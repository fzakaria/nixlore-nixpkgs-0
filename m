From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ollama: expand cmakeFlags array in preBuild
Date: Wed, 02 Dec 2026 13:56:30 +0000
Message-ID: <596611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596611
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ollama has `__structuredAttrs = true` on master now, so `cmakeFlags` is a bash array. The unquoted `$cmakeFlags` in preBuild only passes the first element, so if you add flags with overrideAttrs, only the first one reaches cmake. Switched it to `"''${cmakeFlags[@]}"`.

#580724 has the same line as part of its bigger strictDeps/by-name migration. The bug is already live on master though, so I'm landing it on its own. Once this merges, the hunk just drops out of #580724 on rebase.

One small difference: if someone overrides `cmakeFlags` with a single string like `"-DA=1 -DB=2"`, it now goes through as one argument instead of getting word-split.

Rebased on master (0.40.21). nixpkgs-review on x86_64-linux: ollama and ollama-vulkan built, 0 failed. ollama-cpu is the same drv as ollama there. I didn't build CUDA/ROCm. Before the rebase it also built on aarch64-linux (nixpkgs-review-gha).
With a stub cmake and `cmakeFlags = [ "-DFOO=1" "-DBAR=2" ]`, master dropped `-DBAR=2` and this branch keeps both.

Assisted by Antigravity (Gemini 4 Hydrogen) for testing and verification; reviewed and written by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596611
base-commit: 276ffc24b2c9cfc457b030ea22adea3cb8fbc5f3
