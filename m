From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tinygo
Date: Mon, 30 Mar 2026 16:05:52 +0000
Message-ID: <505037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505037
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Since the update of `go` to `1.26`, the `tinygo` package does not build anymore.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
...
Running phase: checkPhase
# test 'build' command with{,out} -C argument
/build/source/build/tinygo build -C tests/testing/chdir chdir.go && rm tests/testing/chdir/chdir
requires go version 1.19 through 1.25, got go1.26
make: *** [GNUmakefile:555: testchdir] Error 1
error: Cannot build '/nix/store/4yi9j21vml8l19a7s3p697q454q1yrpw-tinygo-0.40.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/h0gs6jxdw753iad0lpl2w5dnnh6rqkqd-tinygo-0.40.1
       Last 25 log lines:
       > src/device/sam/atsamv70q20b.go
       > src/device/sam/atsamv71j19.go
       > src/device/sam/atsamv71j19b.go
       > src/device/sam/atsamv71j20.go
       > src/device/sam/atsamv71j20b.go
       > src/device/sam/atsamv71j21.go
       > src/device/sam/atsamv71j21b.go
       > src/device/sam/atsamv71n19.go
       > src/device/sam/atsamv71n19b.go
       > src/device/sam/atsamv71n20.go
       > src/device/sam/atsamv71n20b.go
       > src/device/sam/atsamv71n21.go
       > src/device/sam/atsamv71n21b.go
       > src/device/sam/atsamv71q19.go
       > src/device/sam/atsamv71q19b.go
       > src/device/sam/atsamv71q20.go
       > src/device/sam/atsamv71q20b.go
       > src/device/sam/atsamv71q21.go
       > src/device/sam/atsamv71q21b.go
       > buildPhase completed in 44 seconds
       > Running phase: checkPhase
       > # test 'build' command with{,out} -C argument
       > /build/source/build/tinygo build -C tests/testing/chdir chdir.go && rm tests/testing/chdir/chdir
       > requires go version 1.19 through 1.25, got go1.26
       > make: *** [GNUmakefile:555: testchdir] Error 1
       For full logs, run:
         nix-store -l /nix/store/4yi9j21vml8l19a7s3p697q454q1yrpw-tinygo-0.40.1.drv
```

### Additional context

_No response_

### System metadata

```shell-session
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 25.11 (Xantusia), 25.11.3202.30a3c519afcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/2ax5fc7s1w96xkav8kjmp29g9gb1sd1y-nixos-25.11/nixos`
```

(but the error happen when running on unstable)

### Notify maintainers

cc @muscaln @NixOS/golang 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505037
