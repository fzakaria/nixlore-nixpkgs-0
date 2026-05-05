From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Tue, 05 May 2026 19:10:37 +0000
Message-ID: <516980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Immich machine-learning acceleration options to the NixOS module:

- `services.immich.machine-learning.acceleration = "cuda"` or `"rocm"` selects `DEVICE` and an `onnxruntime` built with the matching backend.
- `services.immich.machine-learning.hsaGfxVersion` optionally sets `HSA_OVERRIDE_GFX_VERSION`. It is restricted to ROCm; `null` preserves native detection.
- The package override preserves the caller's Python interpreter and composes existing Python package overrides.
- The existing Immich NixOS test checks the machine-learning `/ping` endpoint.

**Current published head:** `31ce8e72a9a58bd98dc1459028f9c6bbc8e8b55c`. The branch currently conflicts with master. A local upstream merge has been prepared, absorbing the already-merged PostgreSQL changes requested to be separated during review. That merge is not published yet, so the public comparison still needs refreshing.

**Qualification is pending.** Earlier reports belong to older revisions, and the retained review reports did not select the module VM test. They do not qualify the current candidate. Once the refreshed branch is published, hosted qualification will explicitly include `nixosTests.immich` and `immich-machine-learning`; overlay-preservation evaluation and full-candidate Codex code review also remain pending. The CPU VM test will not establish CUDA or ROCm inference on real hardware.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

This description and current review follow-up were prepared with OpenCode (OpenAI GPT-6.1 Sol). Earlier branch history and disclosures are retained; these unchecked items do not claim current qualification.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/516980
base-commit: 314aaade19815a66d479298fb8065a01f03ca7de
