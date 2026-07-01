From: "kakooch" <kakooch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] whisper-cli: init at 0.211.0
Date: Wed, 01 Jul 2026 13:43:00 +0000
Message-ID: <537432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537432
X-GitHub-Login: kakooch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Whisper CLI (`whisper`), a Go/Cobra command-line tool for giving an agent a routable Whisper IPv6 identity. Upstream is MIT-licensed: https://github.com/whisper-sec/whisper-cli, homepage https://whisper.online.

The `whisper-*` attribute space already holds speech tools (`whisper-cpp`, `whisperx`, `openai-whisper`), so this package is named `whisper-cli`. The binary stays `whisper` via `meta.mainProgram`, which only soft-collides with `openai-whisper`'s `whisper` binary (attribute names do not collide).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`: `versionCheckHook` runs `whisper --version` in `installCheckPhase` (`Successfully managed to find version 0.210.1`).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. `./result/bin/whisper --version` → `whisper version 0.210.1`.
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

Disclosure, per the [automation/AI policy]: Claude Code (claude-opus-5) assisted with the design and
review of this packaging, and with drafting this pull request summary. The commit carries the required
`Assisted-by:` trailer; this note discloses the summary separately, as the policy asks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537432
base-commit: 7a659f969382cb4f9044222f55e5e006f14e6565
