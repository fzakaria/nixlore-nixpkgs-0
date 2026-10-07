From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.42.1 -> 3.0.0
Date: Wed, 07 Oct 2026 14:18:25 +0000
Message-ID: <571336.c6039919567@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336#issuecomment-6039919567
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty much ready to merge, all of our linking tests pass. The only thing left is mold's test suite itself: unfortunately I don't have time right now to debug [this part](https://github.com/rui314/mold/blob/418dbb773413b8103a8a6e6bd0518cf7494402c2/cli/integration.rs#L5), help would be appreciated.

```
mold-unwrapped>      Running integration.rs (target/x86_64-unknown-linux-gnu/release/deps/integration-7e722bbecc03d518)
mold-unwrapped> skipping targets without both compiler and QEMU: i686, aarch64, aarch64_be, arm, armeb, riscv64, riscv32, ppc, ppc64, ppc64le, sparc64, s390x, sh4, sh4aeb, m68k, loongarch64
mold-unwrapped> abs-reloc-out-of-range: cannot run /build/source/tests/abs-reloc-out-of-range.sh: No such file or directory (os error 2)
mold-unwrapped> abs-reloc-promotion: cannot run /build/source/tests/abs-reloc-promotion.sh: No such file or directory (os error 2)
mold-unwrapped> arch-x86_64-apx-tlsdesc: cannot run /build/source/tests/arch-x86_64-apx-tlsdesc.sh: No such file or directory (os error 2)
```

This probably can be fixed with a simple `cp` or `ln`.
