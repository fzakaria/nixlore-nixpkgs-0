From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qtwebengine on darwin
Date: Wed, 13 Aug 2025 08:46:20 +0000
Message-ID: <433314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433314
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

install jellyfin-media-player

### Can Hydra reproduce this build failure?

I don't know how to use Hydra

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/ss2v198x8qs67vf62553hk5jnjfi2i0q-qtwebengine-5.15.19.drv' failed with exit code 2;
       last 25 log lines:
       >       |                       ^
       > ../../3rdparty/chromium/third_party/blink/renderer/platform/wtf/hash_functions.h:123:51: note: in instantiation of function template specialization 'bit_cast<unsigned int, float>' requested here
       >   123 |   static unsigned GetHash(T key) { return HashInt(bit_cast<Bits>(key)); }
       >       |                                                   ^
       > ../../3rdparty/chromium/third_party/blink/renderer/platform/wtf/hash_functions.h:186:40: note: in instantiation of member function 'WTF::FloatHash<float>::GetHash' requested here
       >   186 |   AddIntToHash(hash, FloatHash<float>::GetHash(value));
       >       |                                        ^
       > In file included from gen/third_party/blink/public/mojom/frame/frame.mojom-blink.cc:12:
       > In file included from gen/third_party/blink/public/mojom/frame/frame.mojom-blink.h:16:
       > In file included from ../../3rdparty/chromium/base/callback.h:15:
       > In file included from ../../3rdparty/chromium/base/callback_internal.h:13:
       > In file included from ../../3rdparty/chromium/base/memory/ref_counted.h:14:
       > In file included from ../../3rdparty/chromium/base/check_op.h:12:
       > ../../3rdparty/chromium/base/template_util.h:138:32: warning: builtin __has_trivial_destructor is deprecated; use __is_trivially_destructible instead [-Wdeprecated-builtins]
       >   138 |       __has_trivial_copy(T) && __has_trivial_destructor(T);
       >       |                                ^
       > 6 warnings generated.
       > ninja: build stopped: subcommand failed.
       > make[3]: *** [Makefile.gn_run:386: run_ninja] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.15.19.drv-0/source/src/core'
       > make[2]: *** [Makefile:89: sub-gn_run-pro-make_first] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.15.19.drv-0/source/src/core'
       > make[1]: *** [Makefile:87: sub-core-make_first] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.15.19.drv-0/source/src'
       > make: *** [Makefile:56: sub-src-make_first] Error 2
       For full logs, run:
         nix log /nix/store/ss2v198x8qs67vf62553hk5jnjfi2i0q-qtwebengine-5.15.19.drv
error: 1 dependencies of derivation '/nix/store/4bw838f60xc4mw2q8s8k5f2lgvnjv930-jellyfin-media-player-1.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ga5rldq060xd3zlr798mhy5hg4547f9-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gnnwd2bm8bmzfls85ynk08fah1y2qfhi-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3p6n4jkw7irfgb22524v2490xkx73vdq-darwin-system-25.11.e04a388.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/77lvwkfifaxaxjncjvr0fc7mwjnrdhfl-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/433314
