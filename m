From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: contour-0.6.3.8249
Date: Mon, 05 Oct 2026 19:17:59 +0000
Message-ID: <570595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570595
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the contour package from 494ce7fd23ff6a5dff39e1fb11e9b6f2ac74bf25.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/0c9imaz1jgwaw3zp9z22cx1rgq5816vb-contour-0.6.3.8249.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/mcifsp041rl4dmj1rnsihzp5nvpalm7y-contour-0.6.3.8249-terminfo
         /nix/store/mnx6ghqvw6vfy7k6bwk97dfsq4sjspkd-contour-0.6.3.8249
       Last 25 log lines:
       > /build/source/src/vtbackend/Image.cpp:159:31: error: 'native_simd' in namespace 'simd' does not name a template type
       >   159 |         using float_v = simd::native_simd<float>;
       >       |                               ^~~~~~~~~~~
       > /build/source/src/vtbackend/Image.cpp:160:29: error: 'rebind_simd_t' in namespace 'simd' does not name a template type
       >   160 |         using int_v = simd::rebind_simd_t<int, float_v>;
       >       |                             ^~~~~~~~~~~~~
       > /build/source/src/vtbackend/Image.cpp:161:35: error: 'float_v' has not been declared; did you mean 'float_t'?
       >   161 |         constexpr int SimdWidth = float_v::size();
       >       |                                   ^~~~~~~
       >       |                                   float_t
       > /build/source/src/vtbackend/Image.cpp:165:37: error: 'int_v' was not declared in this scope; did you mean 'wint_t'?
       >   165 |             auto const globalXVec = int_v([](int i) { return i; }) + (context.cellX + x);
       >       |                                     ^~~~~
       >       |                                     wint_t
       > /build/source/src/vtbackend/Image.cpp:178:51: error: 'static_simd_cast' is not a member of 'simd'; did you mean 'static_pointer_cast'?
       >   178 |                     auto const sourceXVec = simd::static_simd_cast<int>(
       >       |                                                   ^~~~~~~~~~~~~~~~
       >       |                                                   static_pointer_cast
       > /build/source/src/vtbackend/Image.cpp:178:68: error: expected primary-expression before 'int'
       >   178 |                     auto const sourceXVec = simd::static_simd_cast<int>(
       >       |                                                                    ^~~
       > make[2]: *** [src/vtbackend/CMakeFiles/vtbackend.dir/build.make:205: src/vtbackend/CMakeFiles/vtbackend.dir/Image.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:476: src/vtbackend/CMakeFiles/vtbackend.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run:
         nix log /nix/store/0c9imaz1jgwaw3zp9z22cx1rgq5816vb-contour-0.6.3.8249.drv
error: Cannot build '/nix/store/y137cgvwwwsdgjm3siha9fh2shxln8wn-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wzdhm0g8hzngz3xjws5rnjbznziafplq-system-path
error: Cannot build '/nix/store/pibcg4mz3s7rc86k3z5ml864nsifnc6p-nixos-system-n100poe-26.11.20261005.494ce7f.drv'.
       Reason: 1 dependency failed.
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20260914.efe6f07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/niycx1744bsqh1l7ywb8xdpnv96695xi-source`
```
### Notify maintainers

@moni-dz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570595
