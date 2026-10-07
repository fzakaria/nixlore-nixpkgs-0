From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] releaseTools.rpmBuild: don't pass lib to the derivation
Date: Wed, 07 Oct 2026 21:28:58 +0000
Message-ID: <571506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571506
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`releaseTools.rpmBuild` has not evaluated since cdb39a86e0dd7 (Feb 2023). That commit added `lib` to its arguments, but `lib` was never removed from the attributes handed on to `vmTools.buildRPM`. Every call fails with:
```
error: cannot coerce a set to a string: { add = «thunk»; addContextFrom = «thunk»; ... }
```
`releaseTools.debBuild` already removes both `vmTools` and `lib`; this does the same for `rpmBuild`.

## How to test

This needs KVM, because `rpmBuild` runs in a Fedora VM. Save the following as `test-rpmbuild.nix` at the root of a nixpkgs checkout of this branch:
```nix
# Build a tiny RPM with releaseTools.rpmBuild on Fedora 43, install it, and run it.
{
  pkgs ? import ./. { },
}:
let
  src = pkgs.runCommand "hello-vmtools-1.0.tar.gz" { } ''
    mkdir hello-vmtools-1.0
    cat > hello-vmtools-1.0/hello-vmtools.spec <<'EOF'
    Name:      hello-vmtools
    Version:   1.0
    Release:   1
    Summary:   A test package
    License:   MIT
    Source0:   hello-vmtools-1.0.tar.gz
    BuildArch: noarch

    %description
    A test package.

    %prep
    %setup -q

    %install
    mkdir -p %{buildroot}/usr/bin
    install -m 755 hello-vmtools %{buildroot}/usr/bin/hello-vmtools

    %files
    /usr/bin/hello-vmtools
    EOF
    printf '#!/bin/sh\necho hello from rpm\n' > hello-vmtools-1.0/hello-vmtools
    tar czf $out hello-vmtools-1.0
  '';
in
pkgs.releaseTools.rpmBuild {
  name = "hello-vmtools";
  inherit src;
  diskImage = pkgs.vmTools.diskImages.fedora43x86_64;
  diskImageFormat = "qcow2";
  meta.description = "A test package";
  postRPMInstall = ''
    hello-vmtools | grep 'hello from rpm'
  '';
}
```
Then:
```console
$ nix-instantiate test-rpmbuild.nix   # On master this fails with "cannot coerce a set to a string"
$ nix-build test-rpmbuild.nix         # Builds the RPM, installs it in the VM and runs it
$ ls result/rpms/*/
hello-vmtools-1.0-1.noarch.rpm  hello-vmtools-1.0-1.src.rpm
```
`nix-instantiate` already builds the Fedora package closure (import from derivation), so even the first step "quick check takes a little while the first time.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571506
base-commit: 6a8196756aab924f46fe3be35e931882e0304dd1
