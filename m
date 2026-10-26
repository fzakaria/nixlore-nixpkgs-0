From: "kanru" <kanru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] windows.mingw_w64*: build winpthreads with mingw_w64_headers
Date: Mon, 26 Oct 2026 13:01:25 +0000
Message-ID: <579210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579210
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

windres needs the winver.h header from mingw_w64_headers

This fixes the windows.pthreads compile error mentioned in https://github.com/NixOS/nixpkgs/issues/366427, both on `pkgsCross.mingw-ucrt-aarch64` and `pkgsCross.mingw-ucrt-x86_64-llvm`:

* https://hydra.nixos.org/job/nixpkgs/cross-trunk/cross-mingw-ucrt-x86_64-llvm.windows.pthreads.x86_64-linux
* https://hydra.nixos.org/job/nixpkgs/cross-trunk/cross-mingw-ucrt-aarch64.windows.pthreads.x86_64-linux
```
       > src/version.rc:23:10: fatal error: 'winver.h' file not found
       >    23 | #include <winver.h>
```
This should not cause bootstrapping issues. windows.pthreads just need to build after the headers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579210
base-commit: 3e2b01f95ec14f8a0ea776aec35cd6ecd5446a0c
