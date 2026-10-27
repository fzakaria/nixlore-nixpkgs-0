From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.llama-index-core: bundle punkt_tab and tiktoken encodings
Date: Tue, 27 Oct 2026 17:31:39 +0000
Message-ID: <579724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579724
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llama-index-core looks up NLTK `punkt_tab` and tiktoken encodings in `llama_index/core/_static` and downloads them when missing. Only the obsolete `punkt` is bundled, so sentence splitting falls back to a runtime download. Without network access, as in sandboxed services like paperless-ngx, each call blocks until the connection times out (about 9 minutes per document).

- `llama-index-core`:
  - bundle `punkt_tab` and the `cl100k_base` encoding
  - align `dependencies` with `pyproject.toml`; drop `jsonpath-ng`, `pyvis`, `spacy` (optional, lazily imported); `openai`, `pandas` only for checks
  - drop obsolete `pythonRelaxDeps`
  - deselect only network-bound tests instead of whole directories (1435 pass)
- `llama-index-readers-file`, `llama-index-legacy`: declare `pandas`/`openai`, previously propagated by core

`nixpkgs-review`: 58 built. `newelle` fails identically on master (`makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}`). `llama-index-legacy` already fails to import (`pkg_resources`); not addressed here.

Drafted with Claude Code (Claude Opus 5.5); commits carry `Assisted-by:` trailers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579724
base-commit: 2e893f9350fb1157e9137c97b5e3b78523ee4fb7
