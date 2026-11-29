From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linux: Make EFI_ZBOOT and rebuildImage work on riscv64
Date: Sun, 29 Nov 2026 01:16:05 +0000
Message-ID: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No functional change intended for those building an `Image`. This just makes it so we *can* build a `vmlinuz.efi`.

Tested with the following ([logs](https://gist.github.com/dramforever/14abad4432eb760b6cd75a6af9251632)):
```nix
{ pkgs ? import ./. { crossSystem.config = "riscv64-unknown-linux-gnu"; } }:

pkgs.runCommand "tests" {
  __structuredAttrs = true;
  strictDeps = true;

  depsBuildBuild = [ pkgs.pkgsBuildBuild.qemu ];

  firmware = pkgs.OVMF.firmware;

  kernels = [
    "${pkgs.linux_6_1}/Image"
    "${pkgs.linux_6_1.override { target = "vmlinuz.efi"; }}/vmlinuz.efi"
    # "${(pkgs.linuxPackages_6_1.rebuildImage { target = "vmlinuz.efi"; })}/vmlinuz.efi"
    "${pkgs.linux}/Image"
    "${pkgs.linux.override { target = "vmlinuz.efi"; }}/vmlinuz.efi"
    "${(pkgs.linuxPackages.rebuildImage { target = "vmlinuz.efi"; })}/vmlinuz.efi"
  ];
} ''
  for k in "''${kernels[@]}"; do
    echo "========== Testing $k =========="
    file "$k"
    qemu-system-riscv64 -M virt,acpi=off -m 4G \
      -drive file=$firmware,format=raw,unit=0,if=pflash,readonly=on \
      -nographic -kernel "$k" -no-reboot -append 'loglevel=4 panic=-1'
  done |& tee $out
''
```
`rebuildImage` doesn't seem to work with 6.1. However the very same error is reproducible on aarch64 so it probably isn't something wrong introduced in this pull request.
```
  GEN     Makefile
  HOSTCC  scripts/basic/fixdep
/nix/store/3m63pisrz3dfxzrxnyjy5grnsc4l0k9b-linux-6.1.193-dev/lib/modules/6.1.193/source/scripts/Makefile.asm-generic:17: /nix/store/3m63pisrz3dfxzrxnyjy5grnsc4l0k9b-linux-6.1.193-dev/lib/modules/6.1.193/source/include/uapi/asm-generic/Kbuild: No such file or directory
make[1]: *** No rule to make target '/nix/store/3m63pisrz3dfxzrxnyjy5grnsc4l0k9b-linux-6.1.193-dev/lib/modules/6.1.193/source/include/uapi/asm-generic/Kbuild'.  Stop.
make: *** [/nix/store/3m63pisrz3dfxzrxnyjy5grnsc4l0k9b-linux-6.1.193-dev/lib/modules/6.1.193/source/Makefile:1340: uapi-asm-generic] Error 2
make: *** Waiting for unfinished jobs....
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux (see above)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`. (see above)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/594828
base-commit: ae8bdf7e2d1df166c09955bdd25f74563041e633
