From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Sat, 27 Jun 2026 08:39:24 +0000
Message-ID: <514323.c4816134655@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#issuecomment-4816134655
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais @balsoft @howtonotwin 

I'm sorry for the late response.

I investigated the current relationship between `clang` and `clang-tools`, and I now think the best long-term solution is to **merge `clang-tools` into `clang`**; in other words, **deprecate `clang-tools`**.

My reasoning is as follows.

## 1. The current separation does not provide a clear UX boundary

At first glance, `clang` and `clang-tools` seem to represent a separation between the compiler and compiler-related tools. However, this boundary is not actually maintained.

As I tested and confirmed, the current `clang` package can already expose unwrapped tools such as `clang-scan-deps`, `clang-tidy`, `clang-format`, and others. Therefore, keeping `clang-tools` separate does not reliably prevent these tools from being exposed through the `clang` package. In some cases, it even makes the UX worse because wrapped and unwrapped tools can coexist in confusing ways.

## 2. The separation does not reduce dependencies

Both `clang` and `clang-tools` ultimately depend on `clang-unwrapped`. Therefore, the split does not provide a meaningful dependency reduction. It mostly repackages tools that already come from the same upstream `clang-unwrapped` output.

## 3. We cannot draw a clean semantic boundary

Some tools in `clang-tools` are clearly developer-facing, such as `clang-format`, `clang-tidy`, and `clangd`. However, others are closer to build-toolchain components. The most obvious example is `clang-scan-deps`, which is used by CMake as part of the C++ modules build pipeline. There are also offload and linker-related tools such as `clang-offload-bundler`, `clang-offload-packager`, and `clang-linker-wrapper`.

Because of this, I do not think the current `clang` versus `clang-tools` split has a clear semantic basis. It also makes the packaging harder to maintain, because we need to keep deciding which `clang-*` tools should be exposed by `clang` and which should be exposed by `clang-tools`, even though they all originate from the same `clang-unwrapped` package.

## 4. Exposing more Clang tools from the Clang stdenv is a concern, but probably not a fundamental blocker

One possible concern is that merging `clang-tools` into `clang` would make tools such as `clangd`, `clang-format`, or `clang-tidy` visible from a Clang stdenv.

I agree this is not ideal. However, I do not think strict symmetry between GCC and Clang stdenvs is realistic here. Clang upstream ships many compiler-adjacent tools together, and the current nixpkgs split is already not a clean semantic boundary.

Also, unwrapped Clang tools have already been exposed for a long time through the current `clang` package behavior. Because of that, I do not expect the practical behavior change to be very large. In fact, exposing the wrapped tools consistently may be less confusing than accidentally exposing unwrapped ones.

## Proposed direction

Therefore, I think the cleaner direction is:

- make `clang` expose the wrapped Clang toolchain, including the `clang-*` tools;
- keep `clang-tools` temporarily as a compatibility alias or thin wrapper;
- deprecate `clang-tools` over an appropriate transition period.

What do you think about this direction? Do you have any concerns about deprecating `clang-tools` in this way?

If there are no major concerns, I will close this PR and open a new one that focuses on merging `clang-tools` into `clang`.
