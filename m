From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] glew: restore EGL+GLX compatibility patch
Date: Wed, 15 Jul 2026 23:20:36 +0000
Message-ID: <542400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542400
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the downstream patch allowing a single `glew` build to support both EGL and GLX.

The patch [originated in the AUR](https://bugs.archlinux.org/task/64835.html#comment184595) `glew-egl-glx` package and was later [adopted by Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/commit/ca08ff5d4cd3548a593eb1118d0a84b0c3670349). It was later [removed from Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/commit/dfa7ffb3a91b17ff8498aeed0280077729961283)'s packaging repository, and was subsequently [removed from nixpkgs](https://github.com/NixOS/nixpkgs/pull/526521) when the Arch packaging repository stopped carrying it.

Without the patch, applications built with `GLEW_EGL` cannot initialize `GLX`. Several packages have worked around this by overriding `glew`[^2][^3][^4][^5] or through other package specific fixes[^6], while others remain broken[^7].

---

This PR:
- updates the patch for `glew` 2.3.1 and vendor it into nixpkgs
- removes the package specific `glew` overrides that became necessary after the patch was removed

---

The updated patch was verified with `endless-sky`, `meshlab`, `openscad` & `rpcs3`, which build and run correctly without overriding `glew`.

---

#### relevant issues/prs
- https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4661945312
- https://github.com/NixOS/nixpkgs/pull/539294
- https://github.com/NixOS/nixpkgs/pull/530580
- https://github.com/NixOS/nixpkgs/pull/530692
- https://github.com/NixOS/nixpkgs/pull/530605
- https://github.com/NixOS/nixpkgs/pull/542389#issuecomment-4985939760

[^2]: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4661945312
[^3]: https://github.com/NixOS/nixpkgs/pull/539294
[^4]: https://github.com/NixOS/nixpkgs/pull/530580
[^5]: https://github.com/NixOS/nixpkgs/pull/530692
[^6]: https://github.com/NixOS/nixpkgs/pull/530605
[^7]: https://github.com/NixOS/nixpkgs/pull/542389#issuecomment-4985939760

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

[^2]: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4661945312
[^3]: https://github.com/NixOS/nixpkgs/pull/539294
[^4]: https://github.com/NixOS/nixpkgs/pull/530580
[^5]: https://github.com/NixOS/nixpkgs/pull/530692
[^6]: https://github.com/NixOS/nixpkgs/pull/530605
[^7]: https://github.com/NixOS/nixpkgs/pull/542389#issuecomment-4985939760

cc @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542400
base-commit: d4a57f162b50db6d7e49580a772ccbdb3a1605a4
