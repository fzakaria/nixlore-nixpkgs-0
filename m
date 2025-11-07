From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kubelogin
Date: Fri, 07 Nov 2025 15:32:52 +0000
Message-ID: <459492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459492
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. be on `aarch64-darwin` or `x86_64-darwin`
2. `nix-build -A kubelogin`
3. Fail in `checkPhase`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310592644

### Relevant log output

```console
Building subPackage .
Building subPackage ./pkg/cmd
Building subPackage ./pkg/internal/converter
Building subPackage ./pkg/internal/env
Building subPackage ./pkg/internal/pop
Building subPackage ./pkg/internal/pop/cache
Building subPackage ./pkg/internal/pop/cache/internal/aescbc
Building subPackage ./pkg/internal/pop/cache/internal/jwe
Building subPackage ./pkg/internal/testutils
Building subPackage ./pkg/internal/token
Building subPackage ./pkg/internal/token/mock_token
Building subPackage ./pkg/pop
Building subPackage ./pkg/token
buildPhase completed in 42 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok      github.com/Azure/kubelogin      0.717s
ok      github.com/Azure/kubelogin/pkg/internal/converter       0.692s
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
--- FAIL: TestSecureKeyStorage (0.10s)
    --- FAIL: TestSecureKeyStorage/GetSwPoPKeyPersistent_should_use_secure_storage_and_persist_keys (0.06s)
        poptoken_test.go:99: Keys don't match! First KeyID: fUBdiJ-BBRnMrh_V16XxRhaBRzaBfoyVnr8SgSpcHiI, Second KeyID: dq8JIoEvsYX_9R2GvUfCe-KtuBPo8BZ5uiVSgxGL3OA
        poptoken_test.go:104: JWK thumbprints don't match! First: fUBdiJ-BBRnMrh_V16XxRhaBRzaBfoyVnr8SgSpcHiI, Second: dq8JIoEvsYX_9R2GvUfCe-KtuBPo8BZ5uiVSgxGL3OA
FAIL
FAIL    github.com/Azure/kubelogin/pkg/internal/pop     1.249s
FAIL
```

### Additional context

Before release 0.2.11, the developers of kubelogin have [implemented a feature for encrypted caching support for PoP token flow](https://github.com/Azure/kubelogin/commit/bd07cfe9600589b695619751308048087cdf4271), that does use the OS native secure space. 
When running the go tests for that feature, the nix-build breaks. 

As the build log states:
```
Warning: failed to persist PoP key to secure storage: Keychain Error. (-61)
```
That seems to be a permission issue when running the tests in nix environment. Are there known ways to enable usage of macOS Keychain in the nix environment? If no: Is it reasonable to adjust the checkPhase or even patch the source to ignore/remove the test? 

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/mzymn0mxxv2980arra7xvaadqrim5ih4-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/459492
