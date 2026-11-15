From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Sun, 15 Nov 2026 09:22:45 +0000
Message-ID: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- [2.5.3](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.3)
- [2.5.2](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.2)
- [2.5.1](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.1)
- [2.5.0](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.0)

Changes made:

- Build against opencascade-occt_8 and wxinspector (rebuilt against
  orca's own wxWidgets); build the new SolveSpace (slvs) dependency as
  passthru.slvs from the commit upstream pins.
- Add new dependencies: assimp, libdatachannel, openssl, libjpeg, zlib;
  cgal_5 -> cgal (6.2 required); drop glew (no longer used).
- Use nixpkgs python312 as the embedded Python plugin runtime instead of
  the bundled 3.12.13, and nixpkgs uv instead of downloading it at
  configure time.
- Don't copy/install upstream's bundled FFmpeg shared libraries.
- Disable upstream's -Werror via SLIC3R_WARNINGS=OFF instead of
  patching CMakeLists.txt.
- Rebase https://github.com/OrcaSlicer/OrcaSlicer/pull/7650 (update
  check option) onto 2.5.0; the PR head no longer applies (one conflict
  in GUI_App::post_init).
- Replace the wxWidgets 3.3.4 OnComboCloseUp substitution with the
  upstream commit from https://github.com/OrcaSlicer/OrcaSlicer/pull/16370.
- Drop the webkit2gtk link patch (upstream now links it) and the
  PR 15873/16109 patches (included in 2.5.0); refresh the opencv patch.
- Workaround wxWidgets: reused modal dialogs stop appearing after their first use.
  Reported upstream in 3.3.5, but also observed with wxWidgets 3.3.4
  Refer to: https://github.com/wxWidgets/wxWidgets/issues/27215

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588520
base-commit: 72a81828d2b0f47641da4cc42a53e89e05245940
