From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Mon, 23 Mar 2026 14:29:38 +0000
Message-ID: <502666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `google-cloud-sdk` code has quite a few conditional imports. This means we'd corrupt the nix store path _at runtime_ if run with a user that can write to the nix store (e.g. `root`). The behavior can be reproduced using the following:

1. Verify the nix store path:
```
nix store verify /nix/store/<hash>-google-cloud-sdk-<version>
```
2. Count `*.pyc` files in the nix store path
```
/nix/store/<hash>-google-cloud-sdk-<version> -name "*.pyc" | wc -l
```
3. Run some command as `root` (while authenticated, i.e. `gcloud auth list` should show an active command), note that running as non-root/user without write access to the nix store will be fine.
```
sudo /nix/store/<hash>-google-cloud-sdk-<version>/bin/gcloud compute instances list
```
4. Count `*.pyc` files again (will be non-zero)
```
/nix/store/<hash>-google-cloud-sdk-<version> -name "*.pyc" | wc -l
```
5. Verify the nix store path again (will get a hash mismatch):
```
nix store verify /nix/store/<hash>-google-cloud-sdk-<version>
path '/nix/store/<hash>-google-cloud-sdk-<version>' was modified! expected hash 'sha256:19hzap8cfw9d5mlkqyrn004h87pcp2xf5pi8ls9m9clanrwphsg0', got 'sha256:04jcncpqj5mhd0zxvibgp1l95f6qwm0qs61yl07zisbkzhwigksj'
```
This PR does two things, first it sets the `-B` flag in `CLOUDSDK_PYTHON_ARGS`, which prevents writing `*.pyc` files at runtime (see https://docs.python.org/3/using/cmdline.html#cmdoption-B). Second, it runs `compileall` at build time so `google-cloud-sdk` has pre-compiled all cached byte-code at build time to avoid unnecessary runtime overhead (see https://docs.python.org/3/library/compileall.html).

I've also removed the `PYTHONDONTWRITEBYTECODE` environment variable, which only applied here at build time and has no effect at runtime (because environment variables from the build environment are not passed to the python runtime).

This package has quite of a bit of vendored code, some of which is still Python 2, so to avoid failing the build we're ignoring those files when running `compileall`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502666
base-commit: bd4c47d4c26198ddc7c6406cb64089914f8c2e55
