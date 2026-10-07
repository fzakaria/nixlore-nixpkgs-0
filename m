From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] releaseTools.debBuild: make it work
Date: Wed, 07 Oct 2026 22:19:48 +0000
Message-ID: <571523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571523
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #433008.

`releaseTools.debBuild` has not produced a usable package for a while. Three problems were stacked on top of each other:

1. **It crashed before the VM started (#433008).** Since 26eba25577388, the host side of `runInLinuxVM` sources `$stdenv/setup` so that `preVM` can use `$out`. That also runs `postHook` on the host, but `postHook` is meant for the build inside the VM. `runInLinuxImage`'s `postHook` sets `PATH` to the guest's `/usr/bin:/bin`, so `debBuild`'s `propagateImageName` failed on the host with `mkdir: command not found`. `vmTools.runInLinuxVM: do not run postHook on the host` stops that.

3. **Its packages were nearly empty.** checkinstall 1.6.2's `installwatch` no longer sees most file operations on current glibc: a GNU hello `.deb` came out at 840 bytes, with no `/usr/bin/hello`. #571491 fixes that. It also removes checkinstall's `knownVulnerabilities`, which made `debBuild` fail to evaluate without `permittedInsecurePackages`.

5. **`debName` and `debMaintainer` were quoted twice.** The flags were built as `--pkgname="'$debName'"`, so checkinstall received the single quotes as part of the value. `debName = "nix"` produced a package called `0-nix-`. `releaseTools.debBuild: stop quoting debName and debMaintainer twice` passes them through as they are.

`tests.vmTools.buildHelloDebInDebian` builds GNU hello with `debBuild` on Debian 13 and checks the result:

- the package name and maintainer come through;
- `/usr/bin/hello` is in the package;
- nothing from `/nix` is in it. An earlier checkinstall 1.8.3 bug pulled in every program `make install` ran, including a Nix-store bash; #571491 fixes it.

## How to test

This needs KVM. From the root of a nixpkgs checkout of this branch:
```console
$ nix-build -A tests.vmTools.buildHelloDebInDebian
/nix/store/...-hello-debian-13.2-trixie-amd64
$ ls result/debs/
gnu-hello_0.0.0-1_amd64.deb
```
The test's `postInstall` checks the package name, maintainer and contents inside the VM. To look at the package yourself:
```console
$ nix-shell -p dpkg --run 'dpkg-deb --field result/debs/*.deb Package Maintainer Depends; dpkg-deb --contents result/debs/*.deb'
Package: gnu-hello
Maintainer: Nixpkgs <nixpkgs@example.org>
Depends: libc6 (>= 2.34)
./
./usr/
./usr/bin/
./usr/bin/hello
./usr/share/
./usr/share/info/
./usr/share/info/hello.info.gz
./usr/share/locale/...
./usr/share/man/
./usr/share/man/man1/
./usr/share/man/man1/hello.1.gz
```
On master, the same `debBuild` call fails to evaluate because checkinstall 1.6.2 is marked insecure. With `permittedInsecurePackages = [ "checkinstall-1.6.2" ]`, it fails as in #433008:
```
/nix/store/...-functions.sh: line 15: mkdir: command not found
```
With only #571491, the package builds but is named after `debName` with quotes mangled into it, e.g. `0-nix-` for `debName = "nix"`.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571523
base-commit: 0375a8d16d6f749b71ad240b1e129f5baf9882fa
