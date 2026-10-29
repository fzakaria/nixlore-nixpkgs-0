From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] agentaps: 0.6.0 -> 0.7.0
Date: Thu, 29 Oct 2026 11:45:20 +0000
Message-ID: <580481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580481
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Agentaps from 0.6.0 to 0.7.0. Upstream replaces embedded Ghostty with Rio's Rust terminal core and GPUI rendering, so remove the Zig dependencies, Ghostty cache setup, libc++, and libxml2.

Temporarily skip two flaky upstream tests that failed in review CI:

- `claude_auth::tests::background_login_reports_success_and_failure`: launching its temporary script intermittently fails with `ETXTBSY` (Text file busy).
- `system_notifications::tests::reuses_connection_replaces_notifications_and_releases_resources`: intermittently times out waiting for a notification event.

Remove the D-Bus test dependency and configuration patch used only by the skipped notification test. Keep the existing login-shell test skip for sandbox compatibility. Re-enable the two flaky tests once fixed upstream.

[Changelog](https://github.com/cachix/agentaps/blob/v0.7.0/CHANGELOG.md)

Validation:

- `nix-build -A agentaps --no-out-link` passed on the local x86_64-linux checkout with the equivalent packaging: 156 tests passed, one upstream test ignored, and three tests filtered out. The wrapped binary's `--version` install check passed.
- This local checkout predates the PR base; the updated PR head still needs CI validation.
- `nixfmt --check` and `git diff --check` passed.
- The previous PR head built successfully on aarch64-linux in the latest review run. The updated head has not yet been validated on aarch64-linux.
- GUI functionality has not been smoke-tested.

AI disclosure: OpenAI Codex (GPT-6) assisted with the packaging changes, investigation, standalone Rust race reproduction, validation using Nix and formatting checks, commit message, and this PR description. The maintainer approved publishing the temporary workaround.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580481
base-commit: 93e8f2a7f941b4589d7ce03663dbd1520d311016
