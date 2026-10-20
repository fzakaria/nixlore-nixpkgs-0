From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opengothic: fix build with GCC 16
Date: Tue, 20 Oct 2026 21:05:13 +0000
Message-ID: <576551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576551
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build, which has been failing on Hydra since the switch to GCC 16 (https://hydra.nixos.org/build/349504834).

GCC 16 reports `-Warray-bounds` false positives, and upstream builds with `-Werror`:
```
stl_heap.h:245:36: error: array subscript 68 is outside array bounds of 'DynamicWorld::soundOclusion(...) const::CallBack [1]' [-Werror=array-bounds=]
stl_algobase.h:949:25: error: 'void* __builtin_memset(void*, int, long unsigned int)' offset 1 is out of the bounds [0, 1] [-Werror=array-bounds=]
```
- `DynamicWorld::soundOclusion` returns early when `cnt >= FRAC_MAX` before calling `std::sort(frac, frac + cnt)`, so the access is in bounds. This is GCC bug https://gcc.gnu.org/bugzilla/show_bug.cgi?id=124945 ("false std::sort warning: array subscript ... is outside array bounds").
- The second one is inside `std::vector<char>::resize` in `GameMenu::getText`.

Upstream issue: https://github.com/Try/OpenGothic/issues/1010 (still open). The maintainer considers it a bogus GCC diagnostic, and the reporter's workaround is `-Wno-error=array-bounds`, which is what this adds to `NIX_CFLAGS_COMPILE`. The warnings are still printed, just no longer fatal. There's no newer upstream release to bump to.

This change was prepared with the help of Claude Code (Claude Opus 5.5) and reviewed by me before submission; the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576551
base-commit: 0b3faa06e9d36e8e7e188a35a2aa04ff6c11e50e
