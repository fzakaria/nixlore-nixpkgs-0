From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sdroxide: init at 1.5.0
Date: Sun, 23 Aug 2026 21:23:29 +0000
Message-ID: <555859.c5388538507@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859#issuecomment-5388538507
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build currently fails with the following error, apparently related to SIMD intrinsics:

error: intrinsic signature mismatch for `llvm.x86.avx512.vpdpbusd.512`: expected signature `<16 x i32> (<16 x i32>, <16 x i32>, <16 x i32>)`, found `<16 x i32> (<16 x i32>, <64 x i8>, <64 x i8>)`
 --> /rustc/8bab26f4f68e0e26f0bb7960be334d5b520ea452/library/core/src/../../stdarch/crates/core_arch/src/x86/avx512vnni.rs:892:4

error: could not compile `rten-gemm` (lib) due to 1 previous error

I'll have a look at this later, when it's not late at night
