From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] go: only apply PIE by default when CGO is enabled
Date: Wed, 05 Nov 2025 16:19:39 +0000
Message-ID: <458867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458867
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go: set buildmode=exe when CGO_ENABLED=0

To avoid breaking previous documented[^1] behavior of CGO_ENABLED=0
producing fully static binaries we set buildmode=exe. Sadly go
does not support static-pie binaries so this means these packages
lose ASLR.

This is likely to be revisited after branch-off, as
go packages in the main package set with CGO_ENABLED=0 not having
ASLR is not good security posture in the long term and makes
go packages inconsistent with other languages.

[1]: See [#var-go-CGO_ENABLED](https://nixos.org/manual/nixpkgs/stable/#var-go-CGO_ENABLED)

Fixes: #456953
Fixes: 08aadbf8d4dbdab061b455e3181b16046445b48b

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458867 --checkout commit --package pkgsCross.aarch64-multiplatform.athens --package pkgsStatic.athens --package pkgsStatic.clickhouse-backup --package go --package nixosTests.traefik --package pkgsStatic.syncthing --package pkgsMusl.tailscale --package go.tests --package pkgsMusl.clickhouse-backup --package athens --package pkgsCross.aarch64-multiplatform.tailscale --package pkgsCross.ppc64-elfv1.clickhouse-backup --package pkgsi686Linux.clickhouse-backup --package pkgsMusl.athens --package pkgsStatic.tailscale --package syncthing --package pkgsCross.aarch64-multiplatform.clickhouse-backup --package pkgsCross.aarch64-multiplatform.syncthing --package pkgsMusl.go --package clickhouse-backup --package pkgsCross.aarch64-multiplatform.go --package pkgsMusl.syncthing --package pkgsCross.ppc64-elfv1.buildPackages.go --package tailscale --package pkgsStatic.go`
Commit: `533ab22ff06ccc348eb395404e9c19fed53d91c2`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- pkgsCross.aarch64-multiplatform.tailscale
- pkgsCross.aarch64-multiplatform.tailscale.derper - libcap fails to build due to unrecognized -m64 flag
- pkgsStatic.tailscale
- pkgsStatic.tailscale.derper - linking fails, already broken in master which didn't have go PIE changes so seems unrelated

  :white_check_mark: 1 test built:

- nixosTests.traefik

  :white_check_mark: 28 packages built:

- athens
- clickhouse-backup
- go
- go.tests.athens
- go.tests.athens-bin-type
- go.tests.skopeo
- go.tests.skopeo-bin-type
- go.tests.version
- pkgsCross.aarch64-multiplatform.athens
- pkgsCross.aarch64-multiplatform.clickhouse-backup
- pkgsCross.aarch64-multiplatform.go
- pkgsCross.aarch64-multiplatform.syncthing
- pkgsCross.ppc64-elfv1.buildPackages.go
- pkgsCross.ppc64-elfv1.clickhouse-backup
- pkgsMusl.athens
- pkgsMusl.clickhouse-backup
- pkgsMusl.go
- pkgsMusl.syncthing
- pkgsMusl.tailscale
- pkgsMusl.tailscale.derper (pkgsMusl.tailscale.derper.derper)
- pkgsStatic.athens
- pkgsStatic.clickhouse-backup
- pkgsStatic.go
- pkgsStatic.syncthing
- pkgsi686Linux.clickhouse-backup
- syncthing
- tailscale
- tailscale.derper (tailscale.derper.derper)

---

Error logs: `x86_64-linux`

pkgsStatic.tailscale
<pre>            FAIL	tailscale.com/tstest/archtest [build failed]
            FAIL
        qemu_test.go:68: output didn&#x27;t contain &quot;I am linux/386&quot;: # tailscale.com/tstest/archtest.test
            loadinternal: cannot find runtime/cgo
            /nix/store/4l1s1zn1sxadywrljsvn6rszvhndc4kf-go-1.25.3/share/go/pkg/tool/linux_amd64/link: running x86_64-unknown-linux-musl-gcc failed: exit status 1
            /nix/store/3cbr8yngzb6ws1c9h91ki328jrkkilci-x86_64-unknown-linux-musl-gcc-wrapper-14.3.0/bin/x86_64-unknown-linux-musl-gcc -m32 -s -o $WORK/b001/archtest.test -rdynamic /build/go-link-3042358262/go.o
            /nix/store/839vnmmfa4j5sn2mkz6vld7mj7f84nq1-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: skipping incompatible /nix/store/956m2qlyyjx5nm696rnywmasqy7472zw-x86_64-unknown-linux-musl-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-musl/14.3.0/libgcc.a when searching for -lgcc
            /nix/store/839vnmmfa4j5sn2mkz6vld7mj7f84nq1-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: cannot find -lgcc: No such file or directory
            /nix/store/839vnmmfa4j5sn2mkz6vld7mj7f84nq1-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: have you installed the static version of the gcc library ?
            /nix/store/839vnmmfa4j5sn2mkz6vld7mj7f84nq1-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: skipping incompatible /nix/store/fzgh85fq2wnkw716xig70c6crjikcq30-musl-static-x86_64-unknown-linux-musl-1.2.5/lib/libc.a when searching for -lc
            /nix/store/839vnmmfa4j5sn2mkz6vld7mj7f84nq1-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: skipping incompatible /nix/store/fzgh85fq2wnkw716xig70c6crjikcq30-musl-static-x86_64-unknown-linux-musl-1.2.5/lib/libc.a when searching for -lc
            /nix/store/839vnmmfa4j5sn2mkz6vld7mj7f84nq1-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: cannot find -lc: No such file or directory
            /nix/store/839vnmmfa4j5sn2mkz6vld7mj7f84nq1-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: have you installed the static version of the c library ?
            collect2: error: ld returned 1 exit status

            FAIL	tailscale.com/tstest/archtest [build failed]
            FAIL
FAIL
FAIL	tailscale.com/tstest/archtest	2.256s
FAIL</pre>

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458867
base-commit: e84ea3922001ba2dc99598ccbdba793f19a5f347
