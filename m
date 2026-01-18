From: "dengelt" <dengelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: av1an-unwrapped
Date: Sun, 18 Jan 2026 19:05:34 +0000
Message-ID: <481391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481391
X-GitHub-Login: dengelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Clone the latest `nixpkgs` (as of this writing `ebc765e5a92a8bd136943b5b2abf37d64be43828`)
2. Try to build av1an-unwrapped with `nix build -f . av1an-unwrapped`
3. Observe the error mentioned in the logs below

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319409029

### Relevant log output

```console
error: Cannot build '/nix/store/90cf9kdirkik9wr1h065wslws1gzgway-av1an-unwrapped-0.4.4.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/y51jj8wgdhd635z439vg3jckxr2rwzab-av1an-unwrapped-0.4.4
       Last 25 log lines:
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: av_scenechange.e191f3821cd9785f-cgu.0:(.text._ZN14av_scenechange11vapoursynth18VapoursynthDecoder3new17h708bbd9996ff6e9fE+0x2a8): undefined reference to `vsscript_freeScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: av_scenechange.e191f3821cd9785f-cgu.0:(.text._ZN14av_scenechange11vapoursynth18VapoursynthDecoder3new17h708bbd9996ff6e9fE+0x2bc): undefined reference to `vsscript_freeScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: av_scenechange.e191f3821cd9785f-cgu.0:(.text._ZN14av_scenechange11vapoursynth18VapoursynthDecoder3new17h708bbd9996ff6e9fE+0x2d4): undefined reference to `vsscript_freeScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/av1an-30a33b9a077fed72.vapoursynth-dc46cd06c0fd3754.vapoursynth.a16c0e257903b8e7-cgu.0.rcgu.o.rcgu.o: in function `vapoursynth::vsscript::environment::Environment::evaluate_script':
       >           vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN11vapoursynth8vsscript11environment11Environment15evaluate_script17h9d52b2f30af80231E+0x453): undefined reference to `vsscript_evaluateScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN11vapoursynth8vsscript11environment11Environment15evaluate_script17h9d52b2f30af80231E+0x4cc): undefined reference to `vsscript_getError'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/av1an-30a33b9a077fed72.vapoursynth-dc46cd06c0fd3754.vapoursynth.a16c0e257903b8e7-cgu.0.rcgu.o.rcgu.o: in function `vapoursynth::vsscript::environment::Environment::new':
       >           vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN11vapoursynth8vsscript11environment11Environment3new17h4a2fda9802b33d4dE+0x86): undefined reference to `vsscript_createScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN11vapoursynth8vsscript11environment11Environment3new17h4a2fda9802b33d4dE+0xbb): undefined reference to `vsscript_getError'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN11vapoursynth8vsscript11environment11Environment3new17h4a2fda9802b33d4dE+0x134): undefined reference to `vsscript_freeScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN11vapoursynth8vsscript11environment11Environment3new17h4a2fda9802b33d4dE+0x1de): undefined reference to `vsscript_createScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN11vapoursynth8vsscript11environment11Environment3new17h4a2fda9802b33d4dE+0x26f): undefined reference to `vsscript_freeScript'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/av1an-30a33b9a077fed72.vapoursynth-dc46cd06c0fd3754.vapoursynth.a16c0e257903b8e7-cgu.0.rcgu.o.rcgu.o: in function `std::sync::poison::once::Once::call_once::{{closure}}':
       >           vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN3std4sync6poison4once4Once9call_once28_$u7b$$u7b$closure$u7d$$u7d$17hc0b3a31d8b4b6957E+0x18): undefined reference to `vsscript_init'
       >           /nix/store/cl88v2m1y5q3k6jlkq5jjf73nmfgl1px-binutils-2.44/bin/ld: vapoursynth.a16c0e257903b8e7-cgu.0:(.text._ZN3std4sync6poison4once4Once9call_once28_$u7b$$u7b$closure$u7d$$u7d$17hc0b3a31d8b4b6957E+0x1e): undefined reference to `vsscript_getApiVersion'
       >           collect2: error: ld returned 1 exit status
       >           
       >   = note: some `extern` functions couldn't be found; some native libraries may need to be installed or have their path specified
       >   = note: use the `-l` flag to specify native libraries to link
       >   = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib)
       >
       > warning: av1an@0.4.4: could not find repository at '/build/source/av1an'; class=Repository (6); code=NotFound (-3)
       > warning: av1an@0.4.4: VERGEN_GIT_COMMIT_DATE set to default
       > warning: av1an@0.4.4: VERGEN_GIT_SHA set to default
       > error: could not compile `av1an` (bin "av1an") due to 1 previous error
       For full logs, run:
         nix log /nix/store/90cf9kdirkik9wr1h065wslws1gzgway-av1an-unwrapped-0.4.4.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.12-xanmod1, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481391
