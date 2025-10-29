From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cosign
Date: Wed, 29 Oct 2025 22:52:49 +0000
Message-ID: <456842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456842
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build "github:nixos/nixpkgs/2ba43f935f4ef38539be37630dfaf41f632ec2fc#cosign" -vL`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310371318

### Relevant log output

```console
--- FAIL: TestAttestBlobCmdLocalKeyAndCert (0.00s)
panic: runtime error: invalid memory address or nil pointer dereference [recovered, repanicked]
[signal SIGSEGV: segmentation violation code=0x1 addr=0x0 pc=0x2550183]

goroutine 36 [running]:
testing.tRunner.func1.2({0x299bd80, 0x4edda10})
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1875 +0x35b
panic({0x299bd80?, 0x4edda10?})
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/runtime/panic.go:783 +0x132
github.com/sigstore/cosign/v3/cmd/cosign/cli/attest.TestAttestBlobCmdLocalKeyAndCert(0xc000595500)
        /build/source/cmd/cosign/cli/attest/attest_blob_test.go:98 +0x2c3
testing.tRunner(0xc000595500, 0x3175568)
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
        /nix/store/k1kn1c59ss7nq6agdppzq3krwmi3xqy4-go-1.25.2/share/go/src/testing/testing.go:1997 +0x465
FAIL    github.com/sigstore/cosign/v3/cmd/cosign/cli/attest     0.096s
FAIL
```

### Additional context

Fails in the test phase at TestAttestBlobCmdLocalKeyAndCert. Fails on darwin and linux (hydra build linked for linux).

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.11.1) 2.31.1`
 - nixpkgs: `/nix/store/662jhmbp6c94zmk1nrsrc5mid4qbgnzm-source`

### Notify maintainers

@LeSuisse @06kellyjac @developer-guy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456842
