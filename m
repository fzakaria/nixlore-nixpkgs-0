From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-stubs: pin pytest to 9.0
Date: Tue, 28 Jul 2026 10:19:17 +0000
Message-ID: <545267.c5102876328@nixpkgs.nixlore.dev>
In-Reply-To: <545267@nixpkgs.nixlore.dev>
References: <545267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545267#issuecomment-5102876328
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build `crewai`, which depends on `pylance`.
pylance's `lance-linalg` uses `#[target_feature(enable = "avx512vnni")]`:
https://github.com/lance-format/lance/blob/e98930a661016f9d47abe9d70d1593bcd0f5f208/rust/lance-linalg/src/distance/dot_u8.rs#L88

Since rustc 1.96, codegen for this lowers through
`llvm.experimental.vector.partial.reduce.add` into AVX512-VNNI intrinsics
(e.g. `llvm.x86.avx512.vpdpbusd.512`), which LLVM 21 can't instruction-select
on baseline x86-64. nixpkgs currently builds rustc against LLVM 21 instead
of the LLVM 22 upstream pairs with 1.96+, so this fails on NixOS.

The error:
```
error: intrinsic signature mismatch for `llvm.x86.avx512.vpdpbusd.512`: expected signature `<16 x i32> (<16 x i32>, <16 x i32>, <16 x i32>)`, found `<16 x i32> (<16 x i32>, <64 x i8>, <64 x i8>)`
```
Same root cause as:
https://github.com/NixOS/nixpkgs/pull/544495
