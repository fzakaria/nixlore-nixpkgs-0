From: "Kitiara" <Kitiara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: incorrect ABI on aarch64-darwin
Date: Sat, 17 Oct 2026 23:35:03 +0000
Message-ID: <481285.c6243144478@nixpkgs.nixlore.dev>
In-Reply-To: <481285@nixpkgs.nixlore.dev>
References: <481285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481285#issuecomment-6243144478
X-GitHub-Login: Kitiara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also affects GCC 16. Checked on nixpkgs-unstable aa48d3470809 (2026-10-05), `gcc16` 16.2.0 for aarch64-darwin:

- The derivation is configured with `--build=arm64-apple-darwin --host=arm64-apple-darwin --target=arm64-apple-darwin`. `config.sub` turns that into `aarch64-apple-darwin`, without a Darwin version.
- The Darwin arm64 patch applied to it (Homebrew's `gcc-16.2.0.diff`) sets the defaults in `gcc/config.gcc` by triple:
  - `aarch64*-*-darwin2*`: `STACK_USE_CUMULATIVE_ARGS_INIT=1` and `HEAP_TRAMPOLINES_INIT=1`
  - anything else: both `0`

  `aarch64-apple-darwin` matches neither Darwin case, so `-fstack-use-cumulative-args` (darwinpcs packing of arguments passed on the stack) and heap trampolines are both off by default.
- nixpkgs' `libgcc-darwin-detection.patch` already teaches `libgcc/config.host` the bare `*-*-darwin` triple, but nothing does the same for this `config.gcc` case.

The expected result is AAPCS64 stack layout for named arguments smaller than 8 bytes beyond the eighth integer or floating-point argument, which differs from Clang-built code and Apple's libraries. This is from reading the derivation and the patch; I have not run it on an arm64 Mac yet and will follow up with the output of `gcc -Q --help=common | grep stack-use-cumulative-args` and a GCC-to-Clang call test.

A fix along the lines proposed above (passing a versioned triple such as `aarch64-apple-darwin20`, derived from `darwinMinVersion`), or extending the `config.gcc` case to `aarch64*-*-darwin*`, would make both defaults right.
