From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: 12.0.2 -> 12.0.4
Date: Wed, 25 Mar 2026 22:06:00 +0000
Message-ID: <502853.c4130139970@nixpkgs.nixlore.dev>
In-Reply-To: <502853@nixpkgs.nixlore.dev>
References: <502853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502853#issuecomment-4130139970
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, the nixpkgs-review command helped me realize the gnudisassembler extension breaks. It is unrelated to this ghidra update, but because newer gcc (C11) uses `static_assert` as a keyword. So to fix it I had to update libutils version on the extension. It seems [NSA's repo](https://github.com/NationalSecurityAgency/ghidra/blob/7ab9bf6abffb6938d61d072040fc34ad3331332b/GPL/GnuDisassembler/build.gradle#L34-L35) still uses 2.41.
```
● Bash(nix shell nixpkgs#gnumake nixpkgs#gcc nixpkgs#binutils-unwrapped --command bash -c 'make -C /tmp/binutils-test/build all
      2>&1 | tail -40')
  ⎿  these 3 paths will be fetched (0.47 MiB download, 1.71 MiB unpacked):
       /nix/store/p9ivvk3853ha5ij345h6xhav93qwrwld-binutils-2.44-man
       /nix/store/45npani18v2m7sbkrzrv2xyilyghrny9-gnumake-4.4.1
       /nix/store/p75qwzzsxdhpnhdjx4fbjy20p9qxp326-gnumake-4.4.1-man
     copying path '/nix/store/p9ivvk3853ha5ij345h6xhav93qwrwld-binutils-2.44-man' from 'https://cache.nixos.org'...
     copying path '/nix/store/p75qwzzsxdhpnhdjx4fbjy20p9qxp326-gnumake-4.4.1-man' from 'https://cache.nixos.org'...
     copying path '/nix/store/45npani18v2m7sbkrzrv2xyilyghrny9-gnumake-4.4.1' from 'https://cache.nixos.org'...
       CC       z80-dis.lo
       CC       z8k-dis.lo
       CC       aarch64-asm.lo
       CC       aarch64-asm-2.lo
       CC       aarch64-dis.lo
       CC       aarch64-dis-2.lo
       CC       aarch64-opc.lo
       CC       aarch64-opc-2.lo
       CC       alpha-dis.lo
       CC       alpha-opc.lo
       CC       bpf-asm.lo
       CC       bpf-desc.lo
       CC       bpf-dis.lo
       CC       bpf-ibld.lo
       CC       bpf-opc.lo
       CC       ia64-dis.lo
       CC       ia64-opc.lo
       CC       loongarch-opc.lo
       CC       loongarch-dis.lo
       CC       loongarch-coder.lo
       CC       mips-dis.lo
       CC       mips-opc.lo
     In file included from /tmp/binutils-test/src/opcodes/mips-opc.c:29:
     /tmp/binutils-test/src/opcodes/mips-opc.c: In function ‘decode_mips_operand’:
     /tmp/binutils-test/src/opcodes/mips-formats.h:86:7: error: expected identifier or ‘(’ before ‘static_assert’
        86 |       static_assert[(1 << (SIZE)) == ARRAY_SIZE (MAP)]; \
           |       ^~~~~~~~~~~~~
     /tmp/binutils-test/src/opcodes/mips-opc.c:214:15: note: in expansion of macro ‘MAPPED_REG’
       214 |     case 'z': MAPPED_REG (0, 0, GP, reg_0_map);
           |               ^~~~~~~~~~
     make[4]: *** [Makefile:1071: mips-opc.lo] Error 1
     make[4]: Leaving directory '/tmp/binutils-test/build/opcodes'
     make[3]: *** [Makefile:1114: all-recursive] Error 1
     make[3]: Leaving directory '/tmp/binutils-test/build/opcodes'
     make[2]: *** [Makefile:759: all] Error 2
     make[2]: Leaving directory '/tmp/binutils-test/build/opcodes'
     make[1]: *** [Makefile:3570: all-opcodes] Error 2
     make[1]: Leaving directory '/tmp/binutils-test/build'
     make: *** [Makefile:1005: all] Error 2
     make: Leaving directory '/tmp/binutils-test/build'
  ⎿  (timeout 10m)
```
