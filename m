From: "Gestalt337" <Gestalt337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deepseek-harness: init at 0.1.0-rc.6
Date: Sat, 15 Aug 2026 22:12:21 +0000
Message-ID: <553134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553134
X-GitHub-Login: Gestalt337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) 0.1.0-rc.6, a plugin-based agent harness, from the published `@deepseek-ai/dsh` npm release.

The package installs the `dsh` CLI with Node.js 24, invokes Node with the internal-loader access required by the HMR service, supplies its Bash, pnpm, and Linux bubblewrap runtime tools, removes native artifacts for other libc/platform combinations, and preserves the bundled libvips RPATH required by Sharp. The minimal persistent-terminal preset is patched to use the packaged Bash instead of `/bin/bash`, which NixOS does not provide. Install checks cover the reported version, a real Web server startup that remains alive after HMR initialization, default-config output, bundled pnpm discovery, the installed preset's shell path, and an actual `node-pty` spawn.

The npm artifact is used because 0.1.0-rc.6 is the published release and the upstream GitHub repository does not currently have a matching tag. `sourceProvenance` records the prebuilt native dependencies included by the npm dependency graph.

Automation disclosure: OpenAI Codex (GPT-5) assisted with the package implementation and this PR description. Validation used Nix build/install checks (including a real `dsh web` launch and a sandboxed interactive PTY command through the installed minimal preset), `nixfmt`, `nixpkgs-vet`, and `nixpkgs-review`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR: one package built (`deepseek-harness`).
- [x] Tested basic functionality of all binary files in the package.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553134
base-commit: 93e54b4f68b291aaf22d8bc55e0dae788eb89eff
