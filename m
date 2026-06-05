From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.unstructured: bundle NLTK data to fix import-time download
Date: Fri, 05 Jun 2026 18:14:41 +0000
Message-ID: <528525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528525
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstructured/nlp/tokenize.py downloads the `averaged_perceptron_tagger_eng` and `punkt_tab` NLTK corpora at import time unless they are already present on `nltk.data.path`. In offline or read-only/sandboxed environments (such as a systemd service with a read-only filesystem) this fails with `OSError: [Errno 30] Read-only file system: '/nltk_data'` as soon as a consumer imports a partition module (e.g. `unstructured.partition.epub` via open-webui).

Bundle the two required corpora through `nltk-data` and register the directory on `nltk.data.path` with a small postPatch, so importing unstructured works without network access or a writable home. The directory is named `nltk_data` because unstructured's resolver only uses such paths verbatim.

Also import `unstructured.nlp.tokenize` in pythonImportsCheck so the build itself exercises the corpora lookup and guards against regressions.

The problem can be reproduced by a snippet like this in your configuration.nix:
```nix
  services.open-webui = {
    enable = true;
    # Enable open-webui's optional 'unstructured' dependency so it can process document (and other) files.
    package = pkgs.open-webui.overridePythonAttrs (old: {
      dependencies = old.dependencies ++ pkgs.open-webui.optional-dependencies.unstructured;
    });
  };
```
which will cause the following error: https://gist.github.com/grische/4ac1f431df6bc6f1d946c04199690ae3
```
open-webui[36241]: 2026-06-05 11:45:34.920 | ERROR    | open_webui.routers.retrieval:process_file:1741 - [Errno 30] Read-only file system: '/nltk_data'
```
This probably also fixes #361566

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/528525
base-commit: b3ab60af9e2efaba0aae2a7eac1d9da19112a9a0
