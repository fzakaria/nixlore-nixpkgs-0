From: "juacamole" <juacamole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tapioca: init at 1.2.0
Date: Wed, 23 Sep 2026 11:25:01 +0000
Message-ID: <566153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566153
X-GitHub-Login: juacamole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [tapioca](https://github.com/juacamole/tapioca), an agentic coding TUI written in Go: it gives a model file-editing and shell tools behind a permission prompt, and works against a local Ollama or llama.cpp server as well as hosted providers. MIT licensed. I am the upstream author.

It installs two binaries from the same build. Upstream ships `tapio` alongside `tapioca` because Shopify's `tapioca` Ruby gem claims the same command name; `meta.mainProgram` is `tapioca`.

The upstream Go test suite runs in `checkPhase` — it needs `git` (it drives real repositories) and a writable `$HOME`, both provided. All 18 test packages pass in the sandbox.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

Notes on the above:

- I have not run `nixpkgs-review`; this is a new leaf package that nothing else depends on, so it rebuilds nothing but itself. Happy to run it if a reviewer would like it.
- Only `aarch64-linux` is tested — that is the hardware I have. `meta.platforms` is `unix`; the code is portable Go and upstream CI cross-builds for `darwin/arm64`, `darwin/amd64`, `linux/amd64`, `linux/arm64` and `windows/amd64`, but I have not run the Darwin build myself.
- Both `./result/bin/tapioca` and `./result/bin/tapio` were run and report `1.2.0`.

## Automation disclosure

Per the [automation/AI policy], and separately from the `Assisted-by:` trailers on the commits: this contribution was prepared with LLM assistance — Claude Code, models `claude-fable-5-1` and `claude-opus-5`. The package expression, the build and test runs, and this pull request summary were produced with that assistance and reviewed by me before submission. The build was verified by actually building the derivation from the v1.2.0 tag against nixos-unstable and running the resulting binaries.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566153
base-commit: 754a8cbdb46e786cc85188cfa59bed5c2cf94093
