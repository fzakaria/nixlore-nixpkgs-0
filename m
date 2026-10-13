From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `llvm_21`
Date: Tue, 13 Oct 2026 09:37:01 +0000
Message-ID: <573544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On branch `staging`, commit 384846ef5c5738e98100c9379e6019e1021e6c9b , `nix build -f. llvm_21`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
FAIL: LLVM :: tools/llvm-objcopy/MachO/symbol-table.test (55855 of 59389)
******************** TEST 'LLVM :: tools/llvm-objcopy/MachO/symbol-table.test' FAILED ********************
Exit Code: 1

Command Output (stdout):
--
/build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy differ: char 625, line 1

--
Command Output (stderr):
--
/build/llvm-src-21.1.8/llvm/build/bin/yaml2obj /build/llvm-src-21.1.8/llvm/test/tools/llvm-objcopy/MachO/symbol-table.test -o /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp # RUN: at line 18
+ /build/llvm-src-21.1.8/llvm/build/bin/yaml2obj /build/llvm-src-21.1.8/llvm/test/tools/llvm-objcopy/MachO/symbol-table.test -o /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp
/build/llvm-src-21.1.8/llvm/build/bin/llvm-objcopy /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy # RUN: at line 19
+ /build/llvm-src-21.1.8/llvm/build/bin/llvm-objcopy /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy
cmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy # RUN: at line 20
+ cmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy

--

********************

...
...

FAIL: LLVM :: tools/llvm-objcopy/MachO/symbol-table.test (55855 of 59389)
******************** TEST 'LLVM :: tools/llvm-objcopy/MachO/symbol-table.test' FAILED ********************
Exit Code: 1

Command Output (stdout):
--
/build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy differ: char 625, line 1

--
Command Output (stderr):
--
/build/llvm-src-21.1.8/llvm/build/bin/yaml2obj /build/llvm-src-21.1.8/llvm/test/tools/llvm-objcopy/MachO/symbol-table.test -o /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp # RUN: at line 18
+ /build/llvm-src-21.1.8/llvm/build/bin/yaml2obj /build/llvm-src-21.1.8/llvm/test/tools/llvm-objcopy/MachO/symbol-table.test -o /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp
/build/llvm-src-21.1.8/llvm/build/bin/llvm-objcopy /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy # RUN: at line 19
+ /build/llvm-src-21.1.8/llvm/build/bin/llvm-objcopy /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy
cmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy # RUN: at line 20
+ cmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp /build/llvm-src-21.1.8/llvm/build/test/tools/llvm-objcopy/MachO/Output/symbol-table.test.tmp.copy

--

********************
```

### Additional context

Full log:

https://gist.github.com/doronbehar/5336cb21219bc263680f1a60077f7f01


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261005.ca4ebd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/wha05h02h82px8388whp8yk4zc8gxnis-source`

### Notify maintainers

@NixOS/llvm 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573544
