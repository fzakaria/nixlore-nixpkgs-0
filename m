From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snapraid: use the smartmontools store path for smartctl
Date: Sun, 06 Sep 2026 19:38:32 +0000
Message-ID: <560654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560654
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`snapraid smart` cannot discover Nix's smartctl through SnapRAID's conventional system paths. The existing PATH wrapper does not affect that fixed-path lookup.

Use SnapRAID 15.0's native `--with-smartctl` configure option with the smartmontools store executable, as requested in review after #574831 merged. Remove the ineffective PATH wrapper. The option remains Linux-only; the compiled store reference retains the runtime dependency.

Fixes #556499.

Validation on x86_64-linux with sandboxing, October 20:

- Package build and upstream regression suite passed with `doCheck` enabled.
- Controlled runtime comparison with an empty PATH: unchanged 15.0 cannot find smartctl; the revised binary executes the configured store executable. Executable traps at conventional paths do not take precedence.
- A real smartctl invocation against `/dev/null` verifies execution and argument handling through its expected safe device rejection. A separate explicitly synthetic SMART report verifies normal arguments and parser integration. These are controlled probes, not a physical-disk health test of this revision.
- Native derivation/closure checks and actual x86_64-to-aarch64 cross-package evaluation confirm the correct target smartmontools input. Darwin evaluation has no Linux-only flag. No cross or Darwin build is claimed.
- Nix formatting and git whitespace checks passed.

Original investigation assisted by Claude Code (Claude Fable 5.1). The current revision, adversarial verification and this description were assisted by Codex (GPT-6).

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

https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560654
base-commit: a5109f695346c40128226cc6d1ac83863d7ac9d1
