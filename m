From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fastmail-desktop: 1.4.0 -> 1.5.1
Date: Sat, 01 Aug 2026 04:57:55 +0000
Message-ID: <547974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547974
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fastmail unpublished the 1.4.0 release, so the previous download URLs now return 404 and the package could no longer be built. The update script was run against the current latest metadata, which points to 1.5.1 for all three platforms, and the new hashes were verified against freshly downloaded files (sha512 byte-exact match for all three).

The 1.5.1 AppImages no longer bundle the musl variants of sharp, so the `preFixup` hook that removed them is no longer needed. The bundled libvips-cpp is also no longer safe to rewrite with `patchelf`: its `_init` routine lives at file offset `0x25c`, in the region `patchelf` overwrites when it relocates the string table, and the rewritten library segfaults on load. Since the bundled sharp libraries are self-contained and their remaining dependencies are already loaded by Electron, the `autoPatchelfHook` has been removed entirely.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (AppImage structure and sha512 verified; cross-building not practical)
  - [ ] aarch64-darwin (zip sha512 and layout verified; building requires macOS)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (Leaf package; built directly with `nix build` instead.)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (Launched `bin/fastmail` under Xvfb; the main process started, sharp loaded, and the app stayed alive until the timeout killed it.)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (Minor bump, not breaking.)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Automation disclosure: this change was prepared with AI assistance (opencode-zen / deepseek-v4-flash-free) and is disclosed in the commit via an `Assisted-by:` trailer. The result was verified by building the package with `nix build` and launching the resulting binary under Xvfb, as described above, and reviewed before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/547974
base-commit: f94d7021572dbff2b7cfb099643dc247a80e855b
