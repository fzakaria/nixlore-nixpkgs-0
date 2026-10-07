From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vmTools.extractFs, extractMTDfs: fix extraction
Date: Wed, 07 Oct 2026 21:37:06 +0000
Message-ID: <571511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571511
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two fixes to the image extraction helpers.

- **`vmTools.extractMTDfs` always failed.** It loads `mtdchar`, which has been part of `mtd.ko` for a long time, and `zlib`, which is not a module. `modprobe` fails on the first:

  ```
  modprobe: FATAL: Module mtdchar not found in directory /nix/store/...-linux-6.18.55-modules/lib/modules//6.18.55
  ```

  (On master the build then reports "Virtual machine didn't produce an exit code." rather than this error; https://github.com/NixOS/nixpkgs/pull/571508 fixes that separately.)
- **`vmTools.extractFs` and `vmTools.extractMTDfs` skipped dotfiles.** They copied with `cp tmp/* $out/`, so a file such as `.dotfile` at the top of the image was silently left out. `extractFs` also ended with `|| exit 0`, which ignored any error from the copy. Both now copy `tmp/.`, and `extractFs` no longer ignores errors.

## How to test

This needs KVM. Save the following as `test-extract.nix` at the root of a nixpkgs checkout of this branch. It makes an ISO and a JFFS2 image of a small tree with a dotfile and a subdirectory, extracts both, and checks every file:

```nix
{
  pkgs ? import ./. { },
}:
let
  tree = ''
    mkdir -p d/sub
    echo hi > d/a.txt
    echo hidden > d/.dotfile
    echo nested > d/sub/b.txt
  '';
  iso = pkgs.runCommand "test.iso" { nativeBuildInputs = [ pkgs.xorriso ]; } ''
    ${tree}
    xorriso -as mkisofs -R -o $out d
  '';
  jffs2 = pkgs.runCommand "test.jffs2" { nativeBuildInputs = [ pkgs.mtdutils ]; } ''
    ${tree}
    mkfs.jffs2 -r d -o $out -e 128KiB
  '';
  check =
    name: dir:
    pkgs.runCommand "check-${name}" { } ''
      test "$(cat ${dir}/a.txt)" = hi
      test "$(cat ${dir}/.dotfile)" = hidden
      test "$(cat ${dir}/sub/b.txt)" = nested
      touch $out
    '';
in
pkgs.linkFarm "extract-checks" {
  iso = check "iso" (pkgs.vmTools.extractFs { file = iso; });
  jffs2 = check "jffs2" (
    pkgs.vmTools.extractMTDfs {
      file = jffs2;
      fs = "jffs2";
    }
  );
}
```

Then:

```console
$ nix-build --keep-going test-extract.nix
/nix/store/...-extract-checks
```

On master, `check-iso` fails with `cat: .../.dotfile: No such file or directory`, and the JFFS2 extraction fails on `mtdchar`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571511
base-commit: 0eb6df879b6bedf924deede1575b53735e900d8f
