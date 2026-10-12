From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunderbird: use DYLD_FALLBACK_LIBRARY_PATH for gpgme on darwin
Date: Mon, 12 Oct 2026 14:31:41 +0000
Message-ID: <573219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573219
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Thunderbird wrapper puts gpgme's lib directory on `LD_LIBRARY_PATH` so that the external GnuPG fallback (`mail.openpgp.allow_external_gnupg`, needed for smartcards) can load libgpgme. dyld ignores `LD_LIBRARY_PATH`, so on Darwin Thunderbird never finds libgpgme and the fallback cannot work. This sets `DYLD_FALLBACK_LIBRARY_PATH` on Darwin instead; Linux keeps `LD_LIBRARY_PATH`.

Thunderbird opens gpgme by leaf name (`ctypes.open("libgpgme.45.dylib")` in `GPGMELib.sys.mjs`), which dyld resolves through `DYLD_LIBRARY_PATH` or `DYLD_FALLBACK_LIBRARY_PATH`. The fallback variable is used so gpgme's directory cannot shadow libraries that are found through their install names.

Verification:

- On x86_64-linux the out paths of `thunderbird`, `thunderbird-esr`, `thunderbird-latest`, `thunderbird-153`, `thunderbird-bin`, `thunderbird-esr-bin` and `thunderbird-latest-bin` are identical before and after this change, so nothing rebuilds on Linux. On aarch64-darwin only the wrappers change.
- Built `thunderbird` on aarch64-darwin; the wrapper now exports `DYLD_FALLBACK_LIBRARY_PATH` with gpgme's lib directory.
- A leaf-name `dlopen` (via Python `ctypes`) of `libgpgme.45.dylib` fails with that directory on `LD_LIBRARY_PATH` and succeeds with it on `DYLD_FALLBACK_LIBRARY_PATH`; system libraries such as `libSystem.B.dylib` still load with the variable set.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573219
base-commit: f4b14cec47ec748ed26ac2da95e59aa69645c555
