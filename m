From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Tue, 29 Sep 2026 02:56:17 +0000
Message-ID: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stirling PDF 3 adds a new editor and Processor. This updates the Nixpkgs server and desktop packages from 2.14.3 to 3.1.0. See the [3.0.0](https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v3.0.0), [3.0.2](https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v3.0.2), and [3.1.0](https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v3.1.0) release notes for upstream changes.

The 3.1.0 follow-up refreshes both source hashes, the npm and Cargo hashes, and the Gradle dependency lock. A new Nixpkgs update script checks GitHub releases, updates the full and MIT-only source variants, and regenerates the shared dependency lock for both feature sets and all published JPDFium native platforms.

The package still builds Stirling from source. This update refreshes the fixed npm, Cargo, and Gradle dependencies, moves to Gradle 9, packages the font conversion helper needed by the editor, and fixes corpus tests that previously skipped every PDF under Nix's `/build` directory. The service now gives JPDFium a private runtime directory where it can load its native libraries. The Gradle lock covers the published native artifacts, while each build includes only the native for its host.

The default server build keeps its existing login support. That support includes proprietary code, so the package declares the unfree license and installs the license notices. The new `stirling-pdf-free` attribute builds an MIT-only server without built-in login. Its fetched source excludes the directories under Stirling's restricted license. This makes the free package eligible for Nixpkgs' public builds without changing the service's login behavior. The desktop variant remains unfree. The release notes explain how to select the free server. Java dependencies and JPDFium native libraries remain hash-checked artifacts; the package metadata records their binary provenance.

The new NixOS test starts the MIT-only service and checks automatic redaction with a generated PDF. It checks that ordinary text remains readable after native redaction and that the target text is absent from text extraction after native and image redaction. This is a smoke test, not an assurance that every PDF can be safely redacted. [Upstream PR #6865](https://github.com/Stirling-Tools/Stirling-PDF/pull/6865) tracks a case where underlying text may survive redaction.

Related Nixpkgs discussion: [issue #515792](https://github.com/NixOS/nixpkgs/issues/515792) covers the license and login mismatch, and [PR #525735](https://github.com/NixOS/nixpkgs/pull/525735) kept additional features available to avoid removing login on upgrade. [PR #557809](https://github.com/NixOS/nixpkgs/pull/557809) added an expired-certificate test skip that no longer applies and is removed here. [PR #502210](https://github.com/NixOS/nixpkgs/pull/502210) proposes a separate service-module redesign; this update keeps module changes focused on v3. The 3.0.2 release fixes the Processor route issue reported in [upstream issue #8213](https://github.com/Stirling-Tools/Stirling-PDF/issues/8213).

## Things done

- Built on platform:
  - [x] x86_64-linux, all three variants built and passed package tests at 3.1.0 locally
  - [x] x86_64-linux, all three variants built at 3.0.2 in the [green consolidated review](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37111431275)
  - [x] aarch64-linux, all three variants built at 3.0.2 in the same hosted review
  - [x] aarch64-darwin, all three variants built at 3.0.2 and passed package tests in a local sandboxed `nixpkgs-review` run and in the green consolidated hosted review with sandboxing disabled on Darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests], free-server redaction and desktop GUI login tests passed at 3.1.0 on x86_64-linux; the 3.0.2 redaction test also passed in the [hosted review](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37109471910)
  - [x] [Package tests] at `passthru.tests` passed for both server variants and the desktop package at 3.1.0 on x86_64-linux
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality, not applicable
- [x] Invoked `nixpkgs-review` from `nix shell nixpkgs#nixpkgs-review` on aarch64-darwin with `allowUnfree = true`; it built all three variants with `sandbox = true`. The [green consolidated hosted review](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37111431275) built all three variants on x86_64-linux, aarch64-linux, and aarch64-darwin with sandboxing disabled on Darwin; each report had no failed packages. Hosted Darwin runs with [relaxed](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37106155046) and [strict](https://github.com/IanHollow/nixpkgs-review-gha/actions/runs/37109711889) sandbox settings could not resolve a locked Gradle plugin in those runners.
- [x] Tested the free server binary on ARM Darwin: version/status and native and image PDF redaction passed. The desktop GUI was not launched on ARM Darwin.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module, not applicable.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] The contributor should review the final patch and PR text under the [automation/AI policy]. The commit has an `Assisted-by: Codex (GPT-6)` trailer.

For 3.0.2, both source variants and the npm and Cargo hashes were refreshed, and the Gradle lock was regenerated for all published JPDFium natives. Nix parsing, formatting, and `git diff --check` passed. Linux package builds and the 3.0.2 NixOS redaction VM test passed. ARM Darwin builds and tests passed for all three variants locally with sandboxing enabled and in a hosted review with sandboxing disabled. The free server also passed runtime redaction checks on ARM Darwin. The hosted Darwin runs with sandboxing enabled failed to resolve a locked Gradle plugin; the package has `__darwinAllowLocalNetworking = true`, and the exact same derivations built under the local sandbox and hosted unsandboxed runner. Two upstream tests were patched to remove a timing race and a large temporary allocation found during Linux builds.

For 3.1.0, both server variants and the desktop package built with their package tests on x86_64-linux. The free-server NixOS VM test passed startup, version, and native and image redaction checks. The desktop NixOS VM test passed onboarding and login to the provisioned full server; its test VM needed more memory, and the Linux desktop `mainProgram` now points to the installed executable. The updater ran from its executable path, selected the current GitHub release, and exited cleanly when already up to date. ShellCheck, `nixfmt --check`, and `git diff --check` passed. Cross-platform 3.1.0 builds have not been rerun locally.

The PR description was updated with Codex (GPT-6).

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568090
base-commit: 9ea0f380482b4273603af5975b9d91d084536876
