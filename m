From: "neoscaler" <neoscaler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alpaca: add withOptionalDependencies flag
Date: Mon, 02 Nov 2026 19:45:23 +0000
Message-ID: <582380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582380
X-GitHub-Login: neoscaler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `withOptionalDependencies` (default `true`) so the heavy extras can be disabled.

The `optional-dependencies` (speech-to-text, text-to-speech, image-tools) pull in `torch`, `spaCy`, `openai-whisper`, `rembg` and `kokoro`, adding roughly 3.6 GiB to the runtime closure (5.8 GiB -> 2.2 GiB). Alpaca guards those features with `importlib.util.find_spec` and hides the corresponding UI when the modules are missing, so disabling them is supported upstream.

Default behaviour is unchanged.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.

### Test details

Both variants were instantiated with `pkgs.callPackage` against current `master`, since no local nixpkgs checkout was used:

- default (`withOptionalDependencies = true`): derivation unchanged, `/nix/store/q1dcys8fb4cfpi3bzn2g54rsrmzi3qzb-alpaca-9.2.5`, closure 5.8 GiB.
- `withOptionalDependencies = false`: builds, `/nix/store/57c5p2j4y63kxhim06b8qdlmy04fa5hh-alpaca-9.2.5`, closure 2.2 GiB, no `torch`/`whisper`/`rembg`/`kokoro`/`spaCy` in closure.

The GTK application itself was not launched (no display available); the runtime guard was verified in the source (`src/widgets/activities/__init__.py`, `src/widgets/preferences.py`, `src/widgets/voice.py` all use `importlib.util.find_spec`).

### Disclosure

Prepared with LLM assistance (OpenCode, DeepSeek V4.1 Flash 1017); the commit carries an `Assisted-by` trailer, and the diff was reviewed before submission.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582380
base-commit: b83ec346f38cdfb28f96db49ad9000b324bae172
