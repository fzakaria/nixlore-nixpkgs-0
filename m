From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib.systems, bintools-wrapper: fix dynamic linker paths on musl
Date: Wed, 25 Nov 2026 16:10:03 +0000
Message-ID: <593146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593146
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-time evaluation of dynamic linker paths is currently broken on musl (`nixos/ldso`, `stub-ld`, `programs.nix-ld`, `nix-ld`'s `ldpath`, and `nixos/tests/stub-ld`).

Right now `stdenv.hostPlatform.libDir` returns `lib64` on x86_64/mips64/powerpc64 even though musl always uses `/lib`, and `bintools-wrapper` exposes `dynamicLinker` as an unexpanded shell glob (`.../lib/ld-musl-*`).

Upstream musl always uses `/lib/ld-musl-$(ARCH)$(SUBARCH).so.1` across all architectures ([guidelines](https://wiki.musl-libc.org/guidelines-for-distributions.html), [configure](https://git.musl-libc.org/cgit/musl/tree/configure), [Makefile](https://git.musl-libc.org/cgit/musl/tree/Makefile)). Because musl's `configure` derives `SUBARCH` from compiler preprocessor probes rather than the target triple alone, `musl`'s `postInstall` now fails the build if the installed `ld-musl-*.so.1` does not match `hostPlatform.muslArch`.
```
➜ nix-build . --no-out-link --keep-going \
  -A pkgsCross.aarch64-multiplatform-musl.musl \
  -A pkgsCross.musl-power.musl \
  -A pkgsCross.musl32.musl \
  -A pkgsCross.musl64.musl \
  -A pkgsCross.muslpi.musl \
  -A pkgsCross.ppc64-musl.musl \
  -A pkgsCross.riscv64-musl.musl  --extra-trusted-substituters "https://nix-cache.qaq.li/moraxyc"
/nix/store/5d79sfa0l9i29iyakgxdbd0i19j8yx87-musl-aarch64-unknown-linux-musl-1.2.6
/nix/store/agvjvb2ak715pq7gvzgv27klva8naprj-musl-powerpc64le-unknown-linux-musl-1.2.6
/nix/store/h3fn6kni41ym7kbv0gx0kcd5mp1k8akf-musl-i686-unknown-linux-musl-1.2.6
/nix/store/37rbl3pxggav29j9qvxnk8b26f4hi5jn-musl-x86_64-unknown-linux-musl-1.2.6
/nix/store/m6z1k5sq51azsr56985y1cc57pp6im8g-musl-armv6l-unknown-linux-musleabihf-1.2.6
/nix/store/bnd2765r26nq7kksn3qkfx69zbyaswjs-musl-powerpc64-unknown-linux-musl-1.2.6
/nix/store/vzpxfirz2k0i1fcb8lk1q1z28c7l75c3-musl-riscv64-unknown-linux-musl-1.2.6
```
ldso problem will be fixed in #593419

Feel free to suggest changes if this breaks any edge cases or platforms I may have missed!

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/593146
base-commit: 07cc0af22ed96a090f8dfe041fa781490dca1097
