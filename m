From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] conmon: fix static build
Date: Fri, 02 Oct 2026 16:59:49 +0000
Message-ID: <569510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569510
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.conmon` currently fails during evaluation because it
unconditionally includes `systemdMinimal`, which is unavailable on static
hosts.

Omit `systemdMinimal` when it is unavailable for the host platform and pass
conmon's upstream-supported `DISABLE_SYSTEMD=1` flag for static builds. The
native derivation remains unchanged.

Validation:

- Reproduced the original `pkgsCross.musl64.pkgsStatic.conmon` evaluation
  failure.
- Built and ran the x86_64 musl-static binary; verified it has no dynamic
  dependencies or systemd/glibc closure references.
- Cross-built the aarch64 musl-static binary and verified it has no dynamic
  section. It was not executed because the build host is x86_64.
- Confirmed the native x86_64 derivation output path remains unchanged and ran
  `conmon --version`.
- Ran `nixpkgs-review rev HEAD`; it reported no impacted packages in the
  default x86_64-linux package set.

AI disclosure: TraeCode (GPT-5) assisted with investigating the failure,
preparing the patch, validation, commit message, and pull request summary. I
manually reviewed and understand the proposed contribution.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569510
base-commit: df4c47d1f90349efe2c30b8391ffd652cfb788ee
