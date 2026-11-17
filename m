From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aws-lc: fix cross-compilation
Date: Tue, 17 Nov 2026 20:21:12 +0000
Message-ID: <589631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589631
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this issue:
```
[139/489] Generating err_data.c
FAILED: [code=1] crypto/err_data.c /build/source/build/crypto/err_data.c
cd /build/source/crypto/err && /nix/store/3rfsjk1bck6zill4h0kpbm5434k975nv-go-1.27.3/bin/go run err_data_generate.go > /build/source/build/crypto/err_data.c
# command-line-arguments
loadinternal: cannot find runtime/cgo
/nix/store/3rfsjk1bck6zill4h0kpbm5434k975nv-go-1.27.3/share/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
/nix/store/6hv69s5qjlbbsypvf2fqp77ksj3lqfqc-aarch64-unknown-linux-gnu-gcc-wrapper-16.2.0/bin/aarch64-unknown-linux-gnu-gcc -m64 -s -o $WORK/b001/exe/err_data_generate -rdynamic /build/go-link-2074929654/go.o
aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'

[140/489] Building C object crypto/fipsmodule/CMakeFiles/fipsmodule.dir/bcm.c.o
ninja: build stopped: subcommand failed.
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [X] x86_64-linux (pkgsCross.aarch64-multiplatform.aws-lc)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589631
base-commit: 686b62dbfa23d32b6d39d823507490a556182955
