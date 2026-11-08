From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alsa-lib: fix build for FreeBSD
Date: Sun, 08 Nov 2026 01:13:25 +0000
Message-ID: <584781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584781
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`src/ucm/main.c` uses `CLOCK_MONOTONIC_RAW`, which FreeBSD lacks, so alsa-lib fails to build for FreeBSD although `meta.platforms` lists it:

```
main.c:1169:16: error: use of undeclared identifier 'CLOCK_MONOTONIC_RAW'
```

This replaces it with `CLOCK_MONOTONIC` on FreeBSD alone, as FreeBSD's own port does in [`audio/alsa-lib/files/patch-src_ucm_main.c`](https://github.com/freebsd/freebsd-ports/blob/main/audio/alsa-lib/files/patch-src_ucm_main.c).  The attribute is set only for FreeBSD, so the derivations for x86_64-linux and aarch64-linux are unchanged and nothing rebuilds.

Tested on x86_64-linux at a92664ffc with `nix build -f . pkgsCross.x86_64-freebsd.alsa-lib`, which builds, and by comparing `alsa-lib.drvPath` for x86_64-linux and aarch64-linux before and after.  A program built against alsa-lib with the same substitution, at d357a2b, starts on FreeBSD 15.1.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/584781
base-commit: f1bb3a790d9d82f4157dcadfc077510a6b99b200
