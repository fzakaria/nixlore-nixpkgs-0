From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vmTools: fix Debian/Ubuntu images losing `/bin` and half-installing services
Date: Wed, 07 Oct 2026 21:41:12 +0000
Message-ID: <571513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571513
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two bugs left packages in vmTools' Debian and Ubuntu images half-installed. `fillDiskWithDebs` runs `dpkg --install ... || true`, so neither failed the build; the images built and were just broken inside.

- **`vmTools.fillDiskWithDebs: keep directory symlinks when unpacking`.** On merged-/usr distributions, `base-files` ships `/bin`, `/sbin` and `/lib` as symlinks into `/usr`. Every package is unpacked with `dpkg-deb --extract` before any maintainer script runs. When a later package still has a `./bin/` directory entry (e.g. `busybox-static` on Ubuntu 24.04), tar replaced the `/bin` symlink with an empty directory. `/bin/sh` was gone, and every maintainer script after it failed with `unable to execute ... No such file or directory`. Unpacking now uses `tar --keep-directory-symlink`, which is what dpkg itself does.
- **`vmTools: add init-system-helpers to the Debian/Ubuntu base packages`.** Packages that ship a service call `update-rc.d` from their maintainer scripts, and `init-system-helpers` provides it. Without it, `extraPackages = [ "nginx" ]` left `nginx`, `nginx-common` and `initscripts` half-configured (`update-rc.d: not found`). The same goes for any other package with a service.

This changes the contents of every Debian and Ubuntu image, so they all rebuild.

## How to test

This needs KVM. The PR adds a test that boots an Ubuntu 24.04 image containing `busybox-static`. It checks that `/bin` is still a symlink, that `/bin/sh` runs, and that `dpkg --audit` has nothing to report:

```console
$ nix-build -A tests.vmTools.checkMergedUsrInUbuntu
```

For the service-package fix, save the following as `test-nginx-image.nix` at the root of a nixpkgs checkout of this branch:

```nix
# Build a Debian 13 image with nginx and check that every package configured.
{
  pkgs ? import ./. { },
}:
pkgs.vmTools.runInLinuxImage (
  pkgs.runCommand "nginx-image-check"
    {
      diskImage = pkgs.vmTools.diskImageFuns.debian13x86_64 { extraPackages = [ "nginx" ]; };
      diskImageFormat = "qcow2";
    }
    ''
      audit=$(dpkg --audit)
      if [ -n "$audit" ]; then
        echo "$audit" >&2
        exit 1
      fi
      /usr/sbin/nginx -v
      touch $out
    ''
)
```

Then:

```console
$ nix-build test-nginx-image.nix
...
nginx version: nginx/1.26.3
```

Without these commits, the 24.04 image with `busybox-static` has no `/bin/sh`, and in the nginx image `dpkg --audit` lists `initscripts`, `nginx` and `nginx-common` as "only half configured". (Also without https://github.com/NixOS/nixpkgs/pull/571508, a failure inside the VM is reported only as "Virtual machine didn't produce an exit code.")

To check that the other images still build and work:

```console
$ nix-build --keep-going \
    -A tests.vmTools.checkPerlInstalledInDebian \
    -A tests.vmTools.buildPatchelfInDebian \
    -A tests.vmTools.testDebian12i386Image -A tests.vmTools.testDebian12x86_64Image \
    -A tests.vmTools.testDebian13i386Image -A tests.vmTools.testDebian13x86_64Image \
    -A tests.vmTools.testUbuntu2204i386Image -A tests.vmTools.testUbuntu2204x86_64Image \
    -A tests.vmTools.testUbuntu2404x86_64Image -A tests.vmTools.testUbuntu2604x86_64Image
```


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
GitHub: https://github.com/NixOS/nixpkgs/pull/571513
base-commit: f48ad27583764370438bb63ea8a8fd36992631bb
