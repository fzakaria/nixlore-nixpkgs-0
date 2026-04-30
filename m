From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: add enableHostPie option; use it for stdenv bootstrap-tools
Date: Thu, 30 Apr 2026 03:43:29 +0000
Message-ID: <514892.c4349540892@nixpkgs.nixlore.dev>
In-Reply-To: <514892@nixpkgs.nixlore.dev>
References: <514892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514892#issuecomment-4349540892
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GCC's host binaries are linked as fixed-address `EXEC` ELFs with their lowest LOAD segment at `0x10000`. On systems where `vm.mmap_min_addr` is set higher than that (including the [RISE RISC-V Runners](https://riseproject.dev/2026/03/24/announcing-the-rise-risc-v-runners-free-native-risc-v-ci-on-github/)) the kernel refuses the fixed mmap and the bootstrap `cc` segfaults on the very first `expand-response-params` compile.

It's sli....ghtly more complicated than that. The more precise reason is that binutils for riscv64 links *all* PDE (position dependent executable, the opposite of PIE, `e_type = ET_EXEC`) to `0x10000` by default, as configured [in `ld/emulparams/elfl32riscv-defs.sh`](https://sourceware.org/git/?p=binutils-gdb.git;a=blob;f=ld/emulparams/elf32lriscv-defs.sh;h=016556168c30a6a05349d725c112e97137b5359f;hb=HEAD#l30) (the 64-bit one is also based on this file). And on Ubuntu riscv64, `vm.mmap_min_addr` defaults to `0x10000`.

But wait, isn't that exactly right for it to work? It would be if it wasn't for patchelf... https://github.com/NixOS/patchelf/issues/622#issuecomment-3581920875

Patchelf inserts data *below* the lowest address if available, which means that if you patchelf a PDE hard enough, the lowest address bumps down to `0xf000`, which fails on Ubuntu.

As such, although possible (the amount of extra data patchelf needs to insert is basically a matter of luck), I would be surprised if what you've done here reliably (as in, across versions) produces a usable gcc. Even if it does, everything in Nixpkgs that cannot be built as a PIE would potentially have this problem.

Aside from your stopgap, my other two ideas is to

- Fix the patchelf bug (idk how...)
- Bump the `TEXT_START_ADDR=0x10000` in that file to something like `0x100000` (IMHO unlikely to break anything, fingers crossed, knocking on wood, etc)

I'm not against merging this as a stopgap but, pending @NixOS/stdenv approval, maybe we should just `--enable-host-pie` for gcc >= 14, now that it's a thing?
