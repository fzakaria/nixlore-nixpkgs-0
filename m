From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] hindsight-api-slim: init at 1.1.0
Date: Mon, 05 Oct 2026 21:11:16 +0000
Message-ID: <570629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570629
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Hindsight](https://github.com/vectorize-io/hindsight), an agent memory server, in its slim distribution: the FastAPI server and worker, using remote LLM/embedding providers (OpenAI, Anthropic, Gemini, Cohere, or any OpenAI-compatible endpoint) without bundled local ML models.

Commits:
- `maintainers: add brudel`
- `python3Packages.toktok-rs: init at 0.3.0` (new dependency)
- `hindsight-api-slim: init at 1.1.0`

Notes:
- `github-copilot-sdk` is dropped via `pythonRemoveDeps`: it isn't packaged in nixpkgs and is only used by the optional Copilot provider.
- Tests are disabled (`doCheck = false`). The suite is large (~10,000 tests), runs under xdist against a shared PostgreSQL with pgvector, and many tests need external resources. Even after disabling ~50 marks, paths and tests, it kept failing intermittently across machines and nixpkgs commits (mostly timing and concurrency), so the disable list needed constant upkeep. Upstream runs the suite in its own CI.
- Tested instead: import checks, and running the server (migrations, API, retain/recall with OpenRouter and Gemini) on x86_64 and aarch64.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This PR message was prepared with assistance from Claude Opus 5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570629
base-commit: 6d30dff0326bb515afa9af6cc9f7b4847cce6059
