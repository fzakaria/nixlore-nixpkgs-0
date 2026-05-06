From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Wed, 06 May 2026 21:20:40 +0000
Message-ID: <494239.c4392270579@nixpkgs.nixlore.dev>
In-Reply-To: <494239@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#issuecomment-4392270579
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494239`
Commit: `11bfdf45ed62f132ae5e8249da0c06f4d2012e27`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- nanobench
- nanobind
- tt-logger
- tt-umd

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- nanobench
- nanobind
- tt-logger
- tt-umd

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nanobench

  :white_check_mark: 1 package built:

- nanobind

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nanobench

  :white_check_mark: 1 package built:

- nanobind

---

Error logs: `x86_64-darwin`

nanobench
<pre>      | ^
/nix/var/nix/builds/nix-86248-1224427378/source/src/include/nanobench.h:3421:5: error: variable &#x27;sumRangeMeasure&#x27; of type &#x27;double&#x27; can be declared &#x27;const&#x27; [misc-const-correctness,-warnings-as-errors]
 3421 |     double sumRangeMeasure = 0.0;
      |     ^
      |            const
/nix/var/nix/builds/nix-86248-1224427378/source/src/include/nanobench.h:3422:5: error: variable &#x27;sumRangeRange&#x27; of type &#x27;double&#x27; can be declared &#x27;const&#x27; [misc-const-correctness,-warnings-as-errors]
 3422 |     double sumRangeRange = 0.0;
      |     ^
      |            const
/nix/var/nix/builds/nix-86248-1224427378/source/src/include/nanobench.h:3431:5: error: variable &#x27;err&#x27; of type &#x27;double&#x27; can be declared &#x27;const&#x27; [misc-const-correctness,-warnings-as-errors]
 3431 |     double err = 0.0;
      |     ^
      |            const
127 warnings and 1 error generated.
Error while processing /nix/var/nix/builds/nix-86248-1224427378/source/src/test/app/nanobench.cpp.
Suppressed 33 warnings (33 NOLINT).
118 warnings treated as errors
make[2]: *** [CMakeFiles/nanobench.dir/build.make:79: CMakeFiles/nanobench.dir/src/test/app/nanobench.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:251: CMakeFiles/nanobench.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

nanobench
<pre>  585 |     inline double uniform01() noexcept;
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-87031-3508886135/source/src/include/nanobench.h:606:5: error: &#x27;rotl&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
  606 |     static constexpr uint64_t rotl(uint64_t x, unsigned k) noexcept;
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-87031-3508886135/source/src/include/nanobench.h:1027:2: error: preprocessor condition can be written more concisely using &#x27;#ifdef&#x27; [readability-use-concise-preprocessor-directives,-warnings-as-errors]
 1027 | #if defined(_MSC_VER)
      |  ^~ ~~~~~~~~~~~~~~~~~
      |  ifdef _MSC_VER
/nix/var/nix/builds/nix-87031-3508886135/source/src/include/nanobench.h:1046:6: error: preprocessor condition can be written more concisely using &#x27;#ifdef&#x27; [readability-use-concise-preprocessor-directives,-warnings-as-errors]
 1046 | #    if defined(__clang__)
      |      ^~ ~~~~~~~~~~~~~~~~~~
      |      ifdef __clang__
/nix/var/nix/builds/nix-87031-3508886135/source/src/include/nanobench.h:1116:5: error: &#x27;mapRangeMeasure&#x27; must be tagged with the LIBC_INLINE macro; the macro should be placed at the beginning of the declaration [llvmlibc-inline-function-decl,-warnings-as-errors]
 1116 |     static RangeMeasure mapRangeMeasure(RangeMeasure data, Op op) {
      |     ^
      |     LIBC_INLINE
/nix/var/nix/builds/nix-87031-3508886135/source/src/include/nanobench.h:1126:5: error: &#x27;BigO&#x27; must be </pre>
