From: "Mattbusel" <Mattbusel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tokio-prompt-orchestrator: init at 2.4.2
Date: Mon, 16 Nov 2026 02:57:34 +0000
Message-ID: <588862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588862
X-GitHub-Login: Mattbusel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds tokio-prompt-orchestrator, a local proxy that sits in front of an LLM API (OpenAI-compatible, Anthropic, llama.cpp, vLLM). It sends identical prompts upstream once, fails fast with a circuit breaker when the provider is down, and caps spend. You point `OPENAI_BASE_URL` at it and existing clients keep working.

Homepage: https://github.com/Mattbusel/tokio-prompt-orchestrator

I wrote and maintain it upstream, so I am adding myself as the package maintainer in a separate commit.

Notes on the expression:
- Built with the same features the upstream install instructions use (`web-api`, `tantivy`), which gives the single `orchestrator` binary.
- `postPatch` removes upstream's `.cargo/config.toml`, which sets a custom `target-dir` that the cargo install hook does not find.
- The upstream test suite runs in the sandbox and passes. `versionCheckHook` checks `orchestrator --version`.
- I also ran the built binary with `--provider echo` and sent it a chat completion request, which came back as expected.

Disclosure per the automation/AI policy: I used Claude Code (claude-opus-5-5) to draft the expression, compute the hashes and run the checks. I reviewed the diff and the build results. Both commits carry an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/588862
base-commit: 3b899380942e8f5fae0e273fa4bcea0556fefb20
