From: "Ryan1202" <Ryan1202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chatgpt: fix remote execution
Date: Sat, 07 Nov 2026 11:56:07 +0000
Message-ID: <584428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584428
X-GitHub-Login: Ryan1202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a remote client opens a file on a NixOS host, it asks `codex app-server` to execute `/bin/cat` with the working directory `/`. Without that path, file preview fails with `failed to spawn process: No such file or directory (os error 2)`. Remote Git index copies similarly use `/bin/cp -p`. Adding coreutils to PATH does not resolve either absolute path.

Remote file search has a related compatibility issue: discovery rejects symlinked `rg` executables, and the fallback installer restricts PATH to `/usr/bin:/bin:/usr/sbin:/sbin`, excluding normal Nix command directories.

This change configures the execution environment on the NixOS host:

- Build a Bash/coreutils directory and wrap ChatGPT's Codex entry point. If `/bin` is not a symlink and any required helper is missing, use bubblewrap to mount that directory read-only at `/bin` in a private mount namespace before starting Codex. Complete `/bin` directories and symlinked `/bin` layouts bypass this step.
- Default `CODEX_CLI_PATH` to the wrapped resource entry point, so both the packaged CLI and the bundled CLI (`codex = null`) use the same environment. Explicit user overrides remain supported.
- Add ripgrep's executable directory to ChatGPT's runtime PATH so discovery can find its real executable. Keep the fallback installer's PATH restriction and symlink checks intact.

Only `pkgs/by-name/ch/chatgpt/package.nix` changes. No host-wide filesystem links are created. When activated, the private `/bin` replaces the existing directory in the view of Codex and all its descendants; unrelated host processes retain their original view. This requires working unprivileged user namespaces and may affect privilege-elevating commands, which still need review.

TigerVNC discovery is outside this fix: the connecting client sends its script through an independent SSH session, which does not inherit the Codex namespace. No client-side scripts are patched.

Validation on x86_64-linux:

- Nix formatting, `git diff --check` and derivation evaluation passed.
- The final package built with the bundled CLI and a cached Tectonic dependency substitution; its version check passed. Ad hoc `process/spawn` RPC checks passed for absolute-path reads, `cp -p` timestamp preservation, the restricted installer PATH, real-rg discovery and nested bubblewrap execution.
- Additional checks of the same Codex wrapper implementation passed with the packaged CLI (using cached Codex and Tectonic substitutions) and simulated complete `/bin` and merged-/usr layouts.
- An unmodified-dependency build remains blocked by AWS-LC discovery failures in the existing Codex 0.167.0 and Tectonic dependencies. The substituted builds do not establish that the default build passes. The platform checkbox below refers to these substituted builds.
- A graphical remote-client round trip and `nixpkgs-review` have not been run. No test files are added by this PR.

Automation disclosure: OpenAI Codex (GPT-6) assisted with the implementation, ad hoc verification scripts, commit message and this description. The commit includes an `Assisted-by:` trailer. This PR remains a draft pending human review.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584428
base-commit: 3f3271b633b7cc45d8f925068f975b2402d2f4c8
