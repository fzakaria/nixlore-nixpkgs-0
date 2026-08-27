From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crow-translate: 4.0.2 -> 4.1.0
Date: Thu, 27 Aug 2026 10:47:48 +0000
Message-ID: <557010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557010
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crow-translate 4.0.2 -> 4.1.0.

Refiles #556823, which was closed for not following the current PR template; the expression is unchanged from that PR.

Release notes: https://invent.kde.org/office/crow-translate/-/releases/v4.1.0

Upstream changes that affect the expression:
- KF6::IconThemes is now a hard dependency (add kdePackages.kiconthemes; configure fails with "Could NOT find KF6 (missing: IconThemes)" without it)
- New WITH_TTS option, default ON (mirrored as a withTts passthrough flag)
- New ESPEAKNG_USE_SYSTEM option: link the system espeak-ng via pkg-config instead of building the bundled copy. Enabled here; nixpkgs' espeak-ng snapshot provides espeak_TextToPhonemesWithTerminator, and crow's configure probes for that symbol

Built and verified on top of 70a9c9e (nixpkgs != master): binary reports 4.1.0, links the system libespeak-ng.so.1, TTS and OCR symbols present.

Disclosure per the automation policy: the PR body was drafted with LLM help; the expression changes were authored and reviewed by the upstream crow-translate maintainer (co-author of the upstream build changes), and the build output was verified manually.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557010
base-commit: e0628d47112ad318fa9dda31ed4cff8b75fb377d
