From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jetbrains.*-oss: 2025.3 -> 2026.1
Date: Fri, 03 Apr 2026 22:16:10 +0000
Message-ID: <506152.c4185422875@nixpkgs.nixlore.dev>
In-Reply-To: <506152@nixpkgs.nixlore.dev>
References: <506152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506152#issuecomment-4185422875
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs some work to be buildable, some of the extra complications
- `./android/` should contain a checkout of `JetBrains/android` (which revision?)
- in `2026.1` there's a some amount of calling `bazel` from inside bazel rules (might be less in `master`)
- in `2026.1` there's some fetching of bazelisk/bazel binaries to execute them (seems to be less of that in `master`)
- overall process looks convoluted, but seems to be boiling down to `bazel build @community//build:i_build_target`

Not very specific to this package
- in `master` uses `toolchains_llvm` which rely on `/etc/os-release` not available in build sandbox
- `MODULE.bazel.lock` needs to match exact bazel version or be ignored (`--lockfile_mode=off`)
- `.bazelversion` needs to match exact bazel version (`env = { USE_BAZEL_VERSION=bazel_8.version; }` helps)
- remote almost-hermetic jdk toolchain needs dynamic loader and zlib, or be overridden to use nixpkgs-provided jdk

On the positive side
- was able to build it in fhs env on NixOS for `master` version with `bazel_8`, probably can be built without fhs env too
- had a quick attempt at packaging, didn't succeed yet but
  -  `bazel_8/build-support` may need to propagate `postUnpack` (for `./android/` symlink, instead of replacing `src`) and `patches` support, also maybe some helpers for bazel rules patches injection (like `bazel_8/package.nix` already does)
  - so far needed not a lot of package Nix code (may change if brought to buildable state)

Also didn't check what that produces, but assuming it should match the distributed version
