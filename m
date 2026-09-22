From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 22 Sep 2026 01:01:05 +0000
Message-ID: <565635.rc4067674085@nixpkgs.nixlore.dev>
In-Reply-To: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4067674085
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix

```suggestion
  isCross = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
```

this condition is currently incorrect, and breaks cross. for example, if i try to build `pkgsCross.aarch64-multiplatform.goverview` (chosen as a random trivial go-using package) with this PR on an x86_64-linux build machine, building the compiler itself fails with:
```
go> Building Go cmd/dist using /nix/store/pqcj05c58va19l093w8hq96axnqlx3f7-go-1.24.13-linux-amd64-bootstrap/share/go. (go1.24.13 linux/amd64)
go> # _/build/go/src/cmd/dist
go> loadinternal: cannot find runtime/cgo
go> Building Go toolchain1 using /nix/store/pqcj05c58va19l093w8hq96axnqlx3f7-go-1.24.13-linux-amd64-bootstrap/share/go.
go> # bootstrap/cmd/cgo
go> loadinternal: cannot find runtime/cgo
go> # bootstrap/cmd/asm
go> loadinternal: cannot find runtime/cgo
go> # bootstrap/cmd/link
go> loadinternal: cannot find runtime/cgo
go> # bootstrap/cmd/compile
go> loadinternal: cannot find runtime/cgo
go> Building Go bootstrap cmd/go (go_bootstrap) using Go toolchain1.
go> warning: unable to find runtime/cgo.a
go> /build/go/pkg/tool/linux_amd64/link: running aarch64-unknown-linux-gnu-gcc failed: exit status 1
go> /nix/store/0hvd25jcaxcq45gkrgwqmd4gfqixg99h-aarch64-unknown-linux-gnu-gcc-wrapper-15.3.0/bin/aarch64-unknown-linux-gnu-gcc -m64 -o /build/go/pkg/tool/linux_amd64/go_bootstrap -rdynamic /build/go-link-3904994851/go.o
go> aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
go>
go>
go> go tool dist: FAILED: /build/go/pkg/tool/linux_amd64/link -extld=aarch64-unknown-linux-gnu-gcc -L=/build/go/pkg/obj/go-bootstrap/linux_amd64 -o /build/go/pkg/tool/linux_amd64/go_bootstrap /build/go-tool-dist-822653085/cmd/go/_go_.a: exit status 2
```
in order to get this condition to pass these flags in the right cases, we have to make this conditional on the *host* platform and not the target. this is because of the translation between what we're building for:

i am currently building for `goverview` on x86_64-linux to be run on aarch64-linux.  this means that for `goverview`, buildPlatform is x86_64-linux and hostPlatform is aarch64-linux. (`targetPlatform` happens to also be aarch64-linux, but that's mostly irrelevant here; nothing in `goverview` depends on `targetPlatform`) however, to build `goverview`, i need to produce a compiler that builds on x86_64-linux, runs on x86_64-linux, and produces code for aarch64-linux. we get the last one for free because go is always a cross-compiler, but this means that `buildPlatform` and `hostPlatform` are x86_64-linux, while `targetPlatform` is aarch64-linux.

with this conditional as written, this would lead to our build here being considered a cross build, where it is emphatically not that; we are building a `go` binary that will be both used and run on x86_64-linux. thus, we need this conditional to be based on whether building the go *compiler* is cross-compiling, not whether the final package is a cross-build.
