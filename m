From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patchelf: 0.15.2 -> 0.19.2
Date: Thu, 01 Oct 2026 12:25:19 +0000
Message-ID: <569010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569010
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update patchelf from 0.15.2 to 0.19.2. This release fixes executable corruption when patching after stripping, including the GHC bootstrap regression, and avoids unnecessary page allocation when growing sections.

[Changelog](https://github.com/NixOS/patchelf/blob/0.19.2/ChangeLog.md). Related: #566481.

Built on x86_64-linux with staging's existing toolchain using a temporary overlay: 67 upstream tests passed, 4 skipped, including a pass for `strip-gap-rewrite.sh`. Version and formatting checks passed. Full bootstrap and downstream rebuilds remain untested.

The source hash was verified against the official source tarball artifact from the [publish workflow](https://github.com/NixOS/patchelf/actions/runs/36864034605); the release download is still pending publication.

Assisted by Codex (GPT-6) for the package update, validation, and PR description.

## Things done

- Built on platform:
  - [x] x86_64-linux (using staging's existing toolchain as described above)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569010
base-commit: 621f280856e63d113b70e2761d7d2e04324e58a4
