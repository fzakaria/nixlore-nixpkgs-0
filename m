From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: assimp (on zen5)
Date: Thu, 04 Sep 2025 23:10:03 +0000
Message-ID: <440270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440270
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. set build architecture to zen5:
```nix
  nixpkgs.hostPlatform = {
    gcc.arch = "znver5";
    gcc.tune = "znver5";
    system = "x86_64-linux";
  };
```
2. Build an app with dependency on qt like firefox
3. 

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306358698

### Relevant log output

```console
error: builder for '/nix/store/3ydhf8iwypph38rdw8km4zs0x911ascb-assimp-6.0.2.drv' failed with exit code 1;
       last 25 log lines:
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/NoExtension (0 ms)
       > [ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/NoExtensionAndEmptyVersion
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/NoExtensionAndEmptyVersion (0 ms)
       > [ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndEmptyVersion
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndEmptyVersion (0 ms)
       > [ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndVersion
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndVersion (0 ms)
       > [ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndHashInStem
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndHashInStem (0 ms)
       > [ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndInvalidVersion
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndInvalidVersion (0 ms)
       > [ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndDotAndHashInStem
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithExtensionAndDotAndHashInStem (0 ms)
       > [ RUN      ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithTwoExtensions
       > [       OK ] ExtensionTests/ExtensionTest.testGetAndHasExtension/WithTwoExtensions (0 ms)
       > [----------] 8 tests from ExtensionTests/ExtensionTest (0 ms total)
       >
       > [----------] Global test environment tear-down
       > [==========] 591 tests from 117 test suites ran. (1924 ms total)
       > [  PASSED  ] 589 tests.
       > [  FAILED  ] 2 tests, listed below:
       > [  FAILED  ] AssimpAPITest_aiMatrix3x3.aiMatrix3FromToTest
       > [  FAILED  ] AssimpAPITest_aiMatrix4x4.aiMatrix4FromToTest
       >
       >  2 FAILED TESTS
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre855242.d0fc30899600`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/jv32n0xzky98zyl921bbv59zir6plxrz-nixos/nixos`

### Notify maintainers

Unmaintained as per https://github.com/NixOS/nixpkgs/blob/d0fc30899600b9b3466ddb260fd83deb486c32f1/pkgs/by-name/as/assimp/package.nix#L57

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440270
