From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alsa-tools: use postFixup
Date: Fri, 06 Nov 2026 10:03:59 +0000
Message-ID: <583957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583957
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting `fixupPhase` directly replaces the default one, so nothing got stripped and no shebangs got patched. moved the wrapProgram call to postFixup so the default fixup runs.

closure goes from 1467 MiB to 1310 MiB. binaries are stripped now, and ld10k1d and the init_* scripts get proper shebangs instead of /bin/bash and /bin/sh. added bashNonInteractive to buildInputs for that.

one thing that changes: dl10k1, ld10k1 and ld10k1d move from sbin to bin, because the default fixup does that. sbin stays as a symlink so old paths still work.

gcc is still in the closure through fltk, that's a separate thing.

tested on x86_64-linux: compared 16 commands against master, same exit codes and same first line of output. hdajackretask stays up under xvfb, hdspconf, envy24control and hdspmixer report no card as expected. no real hammerfall or emu10k1 hardware tested.

`nixpkgs-review` on x86_64-linux: alsa-tools, bespokesynth and bespokesynth-with-vst2 all build.

Parts of this were done with AI assistance (Claude Code), including the testing. I reviewed all of the changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583957
base-commit: 4f7ca45465dbc45ee5334e35f9f518ed11cfc8c5
