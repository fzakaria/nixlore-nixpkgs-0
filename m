From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix build with rustc 1.96
Date: Tue, 30 Jun 2026 17:31:44 +0000
Message-ID: <537113.c4846239887@nixpkgs.nixlore.dev>
In-Reply-To: <537113@nixpkgs.nixlore.dev>
References: <537113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537113#issuecomment-4846239887
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this was hard, but seems like I found the source of the problem :D
Described this in #staging:nixos.org matrix:

There is a mismatch in versions of llvm we bundle with rustc in nixpkgs, and upstream rustc (e.g oxalica rust-overlay) expects

rustc packaged at staging-next expects llvm to be built with this fix: https://github.com/rust-lang/llvm-project/commit/94e2c19f86a699d7a19ff0f4130b696699189c8d
It is included in official release of rustc 1.96, but is missing from nixpkgs rustc 1.96 as it is using system llvm without this fix

Simple reproducer I found is:

```
use std::arch::x86_64::{_mm512_dpbusd_epi32,__m512i};
#[target_feature(enable = "avx512vnni")]
pub unsafe fn dp(a:__m512i,b:__m512i,c:__m512i)->__m512i{_mm512_dpbusd_epi32(a, b, c)}
```

You can build this code on godbolt's rustc 1.96/with oxalica's rust-overlay, but nixpkgs rustc fails to build it with "rustc-LLVM ERROR: Cannot select: intrinsic %llvm.x86.avx512.vpdpbusd.512" error"
