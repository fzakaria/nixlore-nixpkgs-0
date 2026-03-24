From: "thrix-bot" <thrix-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Build_failure:_winboat_=E2=80=94_Go_1.26.1_fails_to_cross-compi?= =?utf-8?q?le_for_x86=5F64-w64-mingw32?=
Date: Tue, 24 Mar 2026 18:08:19 +0000
Message-ID: <503112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503112
X-GitHub-Login: thrix-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`winboat` fails to build because its dependency Go 1.26.1 fails to cross-compile for `x86_64-w64-mingw32`. Multiple `cmd/*` targets fail with:

```
x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324748576

Last successful build was on 2026-03-06.

### Relevant log output

```console
# cmd/compile
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

# cmd/go
loadinternal: cannot find runtime/cgo
/build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined
collect2: error: ld returned 1 exit status

go tool dist: FAILED: /build/go/pkg/tool/linux_amd64/go_bootstrap install cmd/go cmd/gofmt cmd/asm cmd/cgo cmd/compile cmd/cover cmd/fix cmd/link cmd/preprofile cmd/vet: exit status 1
```

### Additional context

The root cause is in the Go 1.26.1 derivation when built with `x86_64-w64-mingw32-gcc-wrapper-15.2.0` and `x86_64-w64-mingw32-binutils-2.44`. The `_cgo_stub_export` symbol is not defined, causing the linker to fail across all `cmd/*` targets (`cmd/go`, `cmd/compile`, `cmd/link`, `cmd/vet`, `cmd/fix`, `cmd/cgo`).

`winboat` depends on this via `pkgsCross.mingwW64.callPackage ./guest-server.nix {}` which builds a Go-based Windows guest server binary.

### Notify maintainers

@Rexcrazy804 @ppom0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503112
