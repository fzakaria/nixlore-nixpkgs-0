From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Qt apps on macOS
Date: Sun, 19 Jul 2026 10:13:12 +0000
Message-ID: <543468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543468
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

When I try to add KeepassXC or any Qt based app on macOS using nix I get this error:

```sh
error: Cannot build '/nix/store/4c8kvllavksbqnq7wy4hzr96xa6d25k3-keepassxc-2.7.12.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/r7b4ly1h7knwryc8y6klh7qfq23phzqs-keepassxc-2.7.12
       Last 25 log lines:
       > make[2]: *** [tests/CMakeFiles/testentrymodel.dir/build.make:145: tests/testentrymodel] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2697: tests/CMakeFiles/testentrymodel.dir/all] Error 2
       > make[2]: *** [tests/CMakeFiles/testsymmetriccipher.dir/build.make:144: tests/testsymmetriccipher] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2779: tests/CMakeFiles/testsymmetriccipher.dir/all] Error 2
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   484 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > [ 75%] Built target testkeepass2randomstream
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testkeys.dir/build.make:160: tests/testkeys] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2613: tests/CMakeFiles/testkeys.dir/all] Error 2
       > [ 75%] Linking CXX executable testgroup
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   518 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testgroup.dir/build.make:145: tests/testgroup] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2447: tests/CMakeFiles/testgroup.dir/all] Error 2
       > [ 75%] Linking CXX executable testkdbx3
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   538 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testkdbx3.dir/build.make:193: tests/testkdbx3] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2530: tests/CMakeFiles/testkdbx3.dir/all] Error 2
       > [ 76%] Linking CXX executable testkdbx4
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   618 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testkdbx4.dir/build.make:193: tests/testkdbx4] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2572: tests/CMakeFiles/testkdbx4.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/4c8kvllavksbqnq7wy4hzr96xa6d25k3-keepassxc-2.7.12.drv
error: Cannot build '/nix/store/q3rnhf967n8h0lk857b3i8hkbhj5bfj5-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cf9zfarljajxck92mwwbwfwp6k4x302y-home-manager-applications
error: Cannot build '/nix/store/jj1i5nis7cq5aigxwkkw4ash0zj90jl7-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3jy94ln5r1r15lak8ivd20g2fzgj1iji-home-manager-fonts
error: Cannot build '/nix/store/vjjhf8g7mk2g0nxr0xvdh7cb5li9zg6i-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l6p8h7j2bkfjarbjzar644dvgqjsdbgi-home-manager-path
error: Cannot build '/nix/store/nlqgfc4q8r9k3kkg5r77vyldw4fgnymh-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8b71yk1jx72m5915xa2i9fjrvmpvb2fn-home-manager-generation
error: Cannot build '/nix/store/j8k3rn9dwgbvhi9rxjck24322q1x862k-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vm18q92larb8m8iin19xy73x3a34vah8-user-environment
error: Cannot build '/nix/store/dvsvl3d64726h9wghwiyvljh6b5wc42x-activation-username.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lnkzx8lrwl2vhb24958wvkzy47df1lk6-activation-username
❌ git+file:///Users/username/nixfiles#darwinConfigurations.macbook.system
error: Cannot build '/nix/store/fsacci5j4qwjq01ihm060bbm3nhmb9qj-darwin-system-26.11.b4cccbd.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8bcy4lg47vn2ynhfh927893fvklxzzwg-darwin-system-26.11.b4cccbd
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/4c8kvllavksbqnq7wy4hzr96xa6d25k3-keepassxc-2.7.12.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/r7b4ly1h7knwryc8y6klh7qfq23phzqs-keepassxc-2.7.12
       Last 25 log lines:
       > make[2]: *** [tests/CMakeFiles/testentrymodel.dir/build.make:145: tests/testentrymodel] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2697: tests/CMakeFiles/testentrymodel.dir/all] Error 2
       > make[2]: *** [tests/CMakeFiles/testsymmetriccipher.dir/build.make:144: tests/testsymmetriccipher] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2779: tests/CMakeFiles/testsymmetriccipher.dir/all] Error 2
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   484 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > [ 75%] Built target testkeepass2randomstream
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testkeys.dir/build.make:160: tests/testkeys] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2613: tests/CMakeFiles/testkeys.dir/all] Error 2
       > [ 75%] Linking CXX executable testgroup
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   518 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testgroup.dir/build.make:145: tests/testgroup] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2447: tests/CMakeFiles/testgroup.dir/all] Error 2
       > [ 75%] Linking CXX executable testkdbx3
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   538 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testkdbx3.dir/build.make:193: tests/testkdbx3] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2530: tests/CMakeFiles/testkdbx3.dir/all] Error 2
       > [ 76%] Linking CXX executable testkdbx4
       > /nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:   618 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
       > clang++: error: linker command failed with exit code 133 (use -v to see invocation)
       > make[2]: *** [tests/CMakeFiles/testkdbx4.dir/build.make:193: tests/testkdbx4] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:2572: tests/CMakeFiles/testkdbx4.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/4c8kvllavksbqnq7wy4hzr96xa6d25k3-keepassxc-2.7.12.drv
error: Cannot build '/nix/store/q3rnhf967n8h0lk857b3i8hkbhj5bfj5-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cf9zfarljajxck92mwwbwfwp6k4x302y-home-manager-applications
error: Cannot build '/nix/store/jj1i5nis7cq5aigxwkkw4ash0zj90jl7-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3jy94ln5r1r15lak8ivd20g2fzgj1iji-home-manager-fonts
error: Cannot build '/nix/store/vjjhf8g7mk2g0nxr0xvdh7cb5li9zg6i-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l6p8h7j2bkfjarbjzar644dvgqjsdbgi-home-manager-path
error: Cannot build '/nix/store/nlqgfc4q8r9k3kkg5r77vyldw4fgnymh-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8b71yk1jx72m5915xa2i9fjrvmpvb2fn-home-manager-generation
error: Cannot build '/nix/store/j8k3rn9dwgbvhi9rxjck24322q1x862k-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vm18q92larb8m8iin19xy73x3a34vah8-user-environment
error: Cannot build '/nix/store/dvsvl3d64726h9wghwiyvljh6b5wc42x-activation-username.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lnkzx8lrwl2vhb24958wvkzy47df1lk6-activation-username
❌ git+file:///Users/username/nixfiles#darwinConfigurations.macbook.system
error: Cannot build '/nix/store/fsacci5j4qwjq01ihm060bbm3nhmb9qj-darwin-system-26.11.b4cccbd.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8bcy4lg47vn2ynhfh927893fvklxzzwg-darwin-system-26.11.b4cccbd
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.7) 2.34.8`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/543468
