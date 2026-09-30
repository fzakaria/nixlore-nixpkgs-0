From: "j3ssie" <j3ssie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vigolium-bin: init at 0.5.2
Date: Wed, 30 Sep 2026 14:59:36 +0000
Message-ID: <568691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568691
X-GitHub-Login: j3ssie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the upstream Vigolium 0.5.1 release binaries as `vigolium-bin`, providing `bin/vigolium` on x86_64-linux, aarch64-linux, and aarch64-darwin. Vigolium is an MIT-licensed web vulnerability scanner and traffic analysis CLI: https://vigolium.com.

The upstream build combines Go with embedded Bun-compiled helper executables. This package uses the verified upstream release archives, declares `binaryNativeCode` provenance, and installs the license and third-party notices from the matching tag. A reproducible source package would also need to model the companion helper builds and their locked dependencies.

On Linux, helper executables are extracted after installation, so patching the outer Go executable cannot change their ELF interpreter paths. A `buildFHSEnv` wrapper supplies the required runtime libraries and tools while preserving the release binary. On Darwin, a regular wrapper sets the package-manager environment. Both wrappers disable standalone update checks. Chrome/Chromium for browser-dependent features is installed separately; Linux needs user namespaces for the FHS wrapper.

The new maintainer entry for `j3ssie` is in its own commit, with the account ID verified against GitHub.

### Validation

- [CI on all three supported platforms](https://github.com/j3ssie/nixpkgs/actions/runs/36732983220): sandboxed builds, metadata evaluation, installed license/notices, `vigolium version`, and `vigolium --help`.
- A second sandboxed aarch64-linux build in a local Nix container succeeded. The local container restricts `pivot_root`, so startup was verified on the Linux CI runners rather than in that container.
- Both changed Nix files passed the repository's `nixfmt` check; `git diff --check` passed.
- The CI workflow is on a separate fork branch and is not included in this PR.

### Draft and automation disclosure

The code, commit messages, and this PR description were prepared with OpenAI Codex (GPT-6). The commits include the required `Assisted-by:` trailers. Automated verification used Nix sandbox builds, `nixfmt`, and explicit CLI smoke checks in the linked workflow.

This is submitted as a draft pending human self-review under the [Nixpkgs automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy), and discussion of the binary packaging approach. It must not be marked ready for merge until the responsible human contributor has reviewed and understood the contribution. No human review or maintainer acceptance is claimed here.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in `lib/tests` or `pkgs/test`
- [ ] Ran `nixpkgs-review`
- [x] Tested basic functionality of the installed CLI
- [x] Fits the package layout, maintainer entry, commit, and formatting conventions
- [ ] Full human self-review required before marking this AI-assisted draft ready

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568691
base-commit: 8581becaed963128480aa35b716554d3fb635690
