From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.42.1 -> 3.0.0
Date: Sun, 11 Oct 2026 09:25:32 +0000
Message-ID: <571336.c6107566959@nixpkgs.nixlore.dev>
In-Reply-To: <571336@nixpkgs.nixlore.dev>
References: <571336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571336#issuecomment-6107566959
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi I am on aarch64 and got the integration tests to run with 12 failures. Could you please check out https://github.com/jayay/nixpkgs/commit/9f1182a0c2d5f4ced7d76d1e24d1d5201f28defa and run the build? I don't have a x84_64 machine in reach.

The result on aarch64-linux is:

```
     Running integration.rs (target/aarch64-unknown-linux-gnu/release/deps/integration-03b1f39e146c571c)
skipping targets without both compiler and QEMU: x86_64, i686, aarch64_be, arm, armeb, riscv64, riscv32, ppc, ppc64, ppc64le, sparc64, s390x, sh4, sh4aeb, m68k, loongarch64
FAIL aarch64:arch-aarch64-tlsle-ldst (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/arch-aarch64-tlsle-ldst.log)
FAIL aarch64:comdat-odr (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/comdat-odr.log)
completed 100/499
FAIL aarch64:icf (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/icf.log)
FAIL aarch64:icf-preemption (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/icf-preemption.log)
FAIL aarch64:icf-gcc-except-table (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/icf-gcc-except-table.log)
FAIL aarch64:linker-script-group-as-needed (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/linker-script-group-as-needed.log)
completed 200/499
FAIL aarch64:lto-archive (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/lto-archive.log)
FAIL aarch64:mold-wrapper (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/mold-wrapper.log)
completed 300/499
FAIL aarch64:rpath (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/rpath.log)
FAIL aarch64:run (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/run.log)
FAIL aarch64:tls-df-static-tls (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/tls-df-static-tls.log)
completed 400/499
FAIL aarch64:tls-le-error (/build/source/target/aarch64-unknown-linux-gnu/release/mold-test/out/test/results/aarch64/tls-le-error.log)
completed 499/499
aarch64: pass=436 skip=51 fail=12
pass=436 skip=51 fail=12
```
