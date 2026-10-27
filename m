From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnulib: remove unused python3 dependency, add missing install hooks
Date: Tue, 27 Oct 2026 13:54:51 +0000
Message-ID: <579661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579661
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike what the file extension suggests, the `gnulib-tool.py` script has a `#!/bin/sh` shebang, and invokes python3 as a process, so `python3` in the `buildInputs` actually does nothing. E.g. look at the output of the build of `man-db`:
```
./bootstrap: /nix/store/ckfad4djwzpc5m2kfn37rbvcxsdrkpgi-gnulib-20241001/gnulib-tool      --no-changelog     --aux-dir=build-aux     --doc-base=doc     --lib=libgnu     --m4-base=gl/m4/     --source-base=gl/lib/     --tests-base=tests     --local-dir=gnulib-local      --no-conditional-dependencies  --libtool  --macro-prefix=gl  --no-vc-files  --po-base=gl/ref-po --po-domain=man-db     --import ...
gnulib-tool: warning: python3 not found or too old, using the slow shell-based implementation
```
So a) Python doesn't get used at all anyway, and b) we should patch the `gnulib-tool` shebang. The CA hash of the output also doesn't change when removing the `buildInputs`.

Alternatively, we could `wrapProgram` to actually make Python available and I tried this, but then it tries to use `wget` and aborts. The shell script also tries to invoke `wget`, but it swallows the error:
```
[...]
Fetching gnulib PO files from https://translationproject.org/latest/
/nix/store/ckfad4djwzpc5m2kfn37rbvcxsdrkpgi-gnulib-20241001/gnulib-tool.sh: line 5882: wget: not found
ls: cannot access '*.po': No such file or directory
[... build continues ...]
```
Since the status quo is that the fallback bash implementation is used anyway, I opted to remove the `python3` dependency.

Built revdeps `nix-build -A gnu-pw-mgr -A gnum4 -A gss -A hello -A idutils -A lbzip2 -A man-db -A wget2 -A xprintidle-ng` (with this PR stacked on master).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/579661
base-commit: 87e641755fc7011796e3a60cfbcecc04d90990d4
