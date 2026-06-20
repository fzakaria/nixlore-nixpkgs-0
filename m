From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_26
Date: Sat, 20 Jun 2026 13:07:11 +0000
Message-ID: <533619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533619
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

after #532876 landed on 26.05, nodejs 26.3.1 fails to build on aarch64-darwin/x86_64-darwin:

- https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/nodejs_26.aarch64-darwin
- https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/nodejs_26.x86_64-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331682486

### Relevant log output

```console
FAILED: [code=1] obj/deps/v8/src/debug/v8_base_without_compiler.debug-evaluate.o 
clang++ -MMD -MF obj/deps/v8/src/debug/v8_base_without_compiler.debug-evaluate.o.d -D_GLIBCXX_USE_CXX11_ABI=1 -D_FILE_OFFSET_BITS=64 -DNODE_OPENSSL_CONF_NAME=nodejs_conf -DNODE_OPENSSL_CERT_STORE -DICU_NO_USER_DATA_OVERRIDE -DV8_GYP_BUILD -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DBUILDING_V8_SHARED -DBUILDING_V8_PLATFORM_SHARED -D_DARWIN_USE_64_BIT_INODE=1 -DV8_TARGET_ARCH_ARM64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_MACOS '-DV8_EMBEDDER_STRING="-node.20"' -DENABLE_DISASSEMBLER -DV8_PROMISE_INTERNAL_FIELD_COUNT=1 -DOBJECT_PRINT -DV8_INTL_SUPPORT -DV8_TEMPORAL_SUPPORT -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_USE_SIPHASH -DV8_ENABLE_SEEDED_ARRAY_INDEX_HASH -DNDEBUG -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_USE_ZLIB -DV8_ENABLE_LEAPTIERING -DV8_ENABLE_SPARKPLUG -DV8_ENABLE_MAGLEV -DV8_ENABLE_TURBOFAN -DV8_ENABLE_SYSTEM_INSTRUMENTATION -DV8_ENABLE_WEBASSEMBLY -DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS -DV8_ENABLE_CONTINUATION_PRESERVED_EMBEDDER_DATA -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_STATIC -DHWY_BROKEN_TARGETS=HWY_ALL_SVE -I../../deps/v8 -I../../deps/v8/include -I/nix/store/qa3fdfbs0ypr76higqa87rc169fnq2gx-zlib-1.3.2-dev/include -I/nix/store/a7y26mhcq03dn4wgiwr740apd4kwrqln-llhttp-9.4.1-dev/include -I/nix/store/hh0vqmfxjmh3yh36qjzk6w25kdjf0wyz-libuv-1.52.1-dev/include -I/nix/store/lz9j3hnakb105kyyk23mpiyi89z22h19-ada-3.4.4/include -I/nix/store/rlj1ifjkgkla4w94lqcrp8bdj02saaaf-simdjson-4.6.0/include -I/nix/store/z628iihn2b3c9l3b0qjcwq8762pkamc2-simdutf-9.0.0/include -I/nix/store/qvykrmzwy61rwdhmsm1wny62ws3cjjv2-brotli-1.2.0-dev/include -I/nix/store/vbwm4r0p57r3r986lpnaw20q026yzk8q-c-ares-1.34.6-dev/include -I/nix/store/qb2732n05n869z0nini5iyziv3mkcb4j-gtest-1.17.0-dev/include -I/nix/store/8jvbnyr5xlrs2g7jmwvwd30b26s78csw-hdrhistogram_c-0.11.9/include -I/nix/store/8bvx8zslj8hjdgzxzlqb5csfpz56jfk0-merve-1.2.2/include -I/nix/store/ih34wk2ssbz6wq5gnilvsfl3cv4j11xm-nbytes-0.1.4/include -I/nix/store/myf75wyk65bxqxmhxzm5zhwnlcg9ffy9-nghttp2-1.69.0-dev/include -I/nix/store/xs0bjk196ifjrcym0cpzh99a0gpn125y-nghttp3-1.15.0-dev/include -I/nix/store/814y8m5jqsvhxkvslz1xpnhmlz3zysvr-ngtcp2-1.22.1-dev/include -I/nix/store/qjdysn66nxlsp43ffxi96kxpx4vjzq4c-lief-0.17.0/include -I/nix/store/hkyi5gi52z06hyfpcr73pc0wxdm2hx22-sqlite-3.51.2-dev/include -I/nix/store/c9b6vpvnf085v4zl1n0kzq0vcvy4n0j6-libffi-3.5.2-dev/include -I/nix/store/kfn0a4mlvd6sn8mjbn3d9isqd8d0jpcx-temporal_capi-0.2.3/include -I/nix/store/l7iz7wg9knj1cklbxwl1mkgrx8z0prm7-uvwasi-0.0.23/include -I/nix/store/jg2ki5fvwby45jdv5qmwmn6808gfvvks-zstd-1.5.7-dev/include -I/nix/store/8g69q86jfk5rpa34gny4rh057h5yb1nw-openssl-3.6.2-dev/include -I/nix/store/a8dnk8virxxrrpzw5wdx69jqf1cvs97f-icu4c-76.1-dev/include -Igen/inspector-generated-output-root -I../../deps/v8/third_party/inspector_protocol -I../../deps/v8/third_party/fp16/src/include -I../../deps/v8/third_party/highway/src -Igen -Igen/inspector-generated-output-root/include -Igen/generate-bytecode-output-root -I../../deps/v8/third_party/zlib -I../../deps/v8/third_party/zlib/google -I../../deps/v8/third_party/simdutf -I../../deps/v8/third_party/abseil-cpp -O3 -gdwarf-2 -fno-strict-aliasing -fvisibility=hidden -mmacosx-version-min=13.5 -arch arm64 -Wall -Wendif-labels -W -Wno-unused-parameter -std=gnu++20 -stdlib=libc++ -fno-rtti -fno-exceptions -fvisibility-inlines-hidden -Wno-invalid-offsetof -Wno-nullability-completeness  -c ../../deps/v8/src/debug/debug-evaluate.cc -o obj/deps/v8/src/debug/v8_base_without_compiler.debug-evaluate.o
In file included from ../../deps/v8/src/debug/debug-evaluate.cc:5:
In file included from ../../deps/v8/src/debug/debug-evaluate.h:12:
In file included from ../../deps/v8/src/debug/debug-frames.h:11:
../../deps/v8/src/execution/isolate.h:64:10: fatal error: 'unicode/uversion.h' file not found
   64 | #include "unicode/uversion.h"  // Define U_ICU_NAMESPACE.
      |          ^~~~~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.
make: *** [Makefile:159: node] Error 1
```

### Additional context

_No response_

### System metadata

aarch64-darwin/x86_64-darwin

### Notify maintainers

@NixOS/node @aduh95 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/533619
