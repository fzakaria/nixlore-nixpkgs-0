From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vtk: apply the pegtl module rename to 9.6, not 9.5
Date: Sat, 10 Oct 2026 00:34:49 +0000
Message-ID: <572295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572295
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the `vtk_9_5` (`vtk`) and `vtk_9_6` configure failures introduced by #571724 (reported in https://github.com/NixOS/nixpkgs/pull/571724#issuecomment-6086814334):
```
-- Could NOT find PEGTL (missing: PEGTL_INCLUDE_DIR) (Required is at least version "2.0.0")
CMake Error at CMake/vtkModule.cmake:5357 (message):
  Could not find the PEGTL external dependency.
```
a1a2b117f5a7 renames the vendored `VTK::pegtl` module to `VTK::vtkpegtl` to avoid a clash with the `pegtl` target exported by openusd, and selects `VTK_MODULE_USE_EXTERNAL_VTK_vtkpegtl=OFF` for 9.6. However, the rename was gated on `versionOlder version "9.6"`, the inverse of the flag's `versionAtLeast version "9.6"`. (The revision reviewed in that PR had it right, as `if versionOlder … then null else …`; the condition was not flipped when it was rewritten to `optionalString` in the final force-push.) Both VTK 9.5.2 and 9.6.2 ship the module as `VTK::pegtl`, so on master:

- 9.5: the module is renamed, but the flag names `pegtl`, so `VTK_USE_EXTERNAL=ON` makes VTK look for a system PEGTL.
- 9.6: the module is not renamed, but the flag names `vtkpegtl`, with the same result.

This gates the rename on `versionAtLeast version "9.6"`; only 9.6 depends on openusd.

Verification (x86_64-linux, each built from source):

| Build | Result |
| --- | --- |
| `vtk_9_5`, master | fails (PEGTL not found) |
| `vtk_9_6`, master | fails (PEGTL not found) |
| `vtk_9_5`, this PR | builds; installed CMake config references `VTK::pegtl` |
| `vtk_9_6`, this PR | builds; installed CMake config references `VTK::vtkpegtl` |
| `vtk_9_6`, this PR with the rename removed and the flag set to `pegtl` (pre-#571724 configuration) | fails in openusd's `pxrTargets.cmake`: `Targets Defined: pegtl`, so the rename is still required on 9.6 |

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

AI disclosure: the investigation, the change, the commit message, and this description were produced with Claude Code (Claude Opus 5.5); the commit carries an `Assisted-by:` trailer.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572295
base-commit: 19c766f93edc5352f6f3587929c1c8051ee97647
