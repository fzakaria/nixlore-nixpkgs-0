From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openclaw: 2026.6.33 -> 2026.9.2
Date: Mon, 07 Sep 2026 20:54:44 +0000
Message-ID: <561027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561027
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Update OpenClaw from 2026.6.33 to [2026.9.2](https://github.com/openclaw/openclaw/releases/tag/v2026.9.2).

- Use source-built pnpm 12 and Node 24, satisfying both OpenClaw and Matrix crypto's engine requirements.
- Use lockfile-matched rolldown, upstream's integrated UI build, and the required runtime workspaces.
- Prefetch Matrix native artifacts for offline installation and supply platform-appropriate runtime libraries.
- Retain the locked GitHub Copilot CLI 1.0.80, SDK 1.0.11, and host platform payload; apply the Linux runtime fixups they require.
- Correct the inherited MIT-only metadata to mixed MIT/unfree with native-binary provenance, and allow the updater to evaluate that classification.
- Advertise `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`, rather than the previous overbroad platform list. The existing prompt-injection warning remains.

## Draft: prerequisite and unresolved runtime treatment

**Not ready to merge.** This package-local change depends on https://github.com/NixOS/nixpkgs/pull/547612, checked at https://github.com/NixOS/nixpkgs/commit/e97c70d3e2e777ddff111564204bdb9f1edfa827. It does not duplicate that PR's global pnpm changes. Bare master at the selected base lacks `pnpm_12`, so evaluation is expected to fail until the prerequisite is available.

Validation combined this OpenClaw diff with the prerequisite on https://github.com/NixOS/nixpkgs/commit/cc9f0b84452e7beaebc56b51d95af2879ea3c105. The prerequisite's pnpm definition hunk needed context adaptation to retain that base's newer pnpm 11.25.0 and vulnerability metadata; pnpm 12 and fetcher semantics were preserved. The Rust builder file matches the prerequisite head exactly.

## Copilot behavior

Source-built pnpm 12.3.4 installs the complete original lock graph, including the Copilot CLI 1.0.80, SDK 1.0.11, and host platform payload. On Linux, the package applies the required ELF fixups and adds the webview/runtime libraries. The bundled webview needs `libxdo.so.3`, so the package locally downgrades nixpkgs' xdotool 4 to xdotool 3 rather than using its incompatible `libxdo.so.4`. The strip exclusion is narrowly limited to the six locked Copilot Node SEA package paths—Linux glibc, Linux musl, and Darwin for x64 and arm64—while sibling and unrelated native controls remain selected for stripping.

On x86_64-linux/glibc, the installed native payload and launcher both pass `--version` and `--help`; the launcher-to-platform link, bundled plugin discovery, payload links, and runtime-library resolution also pass. A sandboxed, credential-free SDK `CopilotClient.start()` / `stop()` handshake succeeds in `mode: "empty"`. No authentication, model conversation, inference, or prompt submission was tested.

## Validation

Built the combined source on **x86_64-linux/glibc** with sandboxing enabled, pnpm 12.3.4 and Node 24.19.0. Separately, a full local NixOS system build passed using the immutable prerequisite https://github.com/NixOS/nixpkgs/commit/e97c70d3e2e777ddff111564204bdb9f1edfa827 plus the published OpenClaw patch https://github.com/samuela/nixpkgs/commit/7c6e462032fd06680de5c56e44694d8a53677e21. This is local composition validation, not upstream bare-master CI. Verified:

- CLI version/help, all three executable aliases, and bash/fish/zsh completions. The cited successful runtime checks were rerun with disposable config/state directories; one earlier completion invocation was not isolated and read the live config.
- Matrix native-module loading on Node 24.
- 1,218 UI asset hashes, HTML references, runtime workspace imports, and OpenAI/Codex plugin manifests.
- Copilot CLI 1.0.80, Linux x64 native payload, SDK 1.0.11 import, launcher/platform and payload links, native and launcher `--version`/`--help`, bundled plugin discovery, runtime-library resolution, and a sandboxed SDK start/stop handshake.
- Copilot ELF dependency resolution, including the webview addon's `libxdo.so.3` requirement and the compatibility library's matching SONAME.
- The actual stdenv strip-selection fixture across all six locked 1.0.80 platform paths (`linux-{x64,arm64}`, `linuxmusl-{x64,arm64}`, and `darwin-{x64,arm64}`), with sibling and unrelated native controls still selected for stripping.
- Normal symlink QA, formatting, and diff checks.
- Non-mutating updater evaluation with both unfree/insecure opt-ins.

`aarch64-linux/glibc`, `aarch64-darwin`, and `x86_64-linux/musl` were **evaluated only**, not built or runtime-tested. Only x86_64-linux/glibc was built and runtime-tested. The stdenv fixture exercises strip selection for all six real package paths; it does not exercise non-host payload runtime behavior. `aarch64-linux/musl` is explicitly rejected by the Matrix loader constraint.

`nixpkgs-review` has not passed: the pre-submission WIP attempt omitted untracked prerequisite/patch files and failed before package evaluation. Direct combined-source builds and the checks above passed. The final output closure is approximately 3.7 GiB.

## AI assistance

Prepared with Pi and GPT-5.6 Sol, including implementation, validation, review fixes, and this description. Earlier packaging/research used Pi with GPT-6 Astra and materially informed the change. The commit includes `Assisted-by:` trailers. Independent AI review does not replace the author's review required by the [nixpkgs automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/561027
base-commit: 7d2334836dbddf978af7a92d12624b290d473302
