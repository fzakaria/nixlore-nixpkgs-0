From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: enable risc-v
Date: Sun, 16 Nov 2025 09:45:15 +0000
Message-ID: <461813.rc2531783864@nixpkgs.nixlore.dev>
In-Reply-To: <461813.patch.bd4121384165@nixpkgs.nixlore.dev>
References: <461813@nixpkgs.nixlore.dev> <461813.patch.bd4121384165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461813#discussion_r2531783864
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -87,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--disable-legacy-actions"
>      "--with-arm"
>      "--with-aarch64"
> +    "--with-riscv64"

```suggestion
    "--with-riscv"
```

With the corrected flag:
```
checking whether to include riscv processor support... yes
...
gcc -DHAVE_CONFIG_H -I. -I..  -I. -I.. -I../auparse -I../common  '-DTABLE_H="riscv64_table.h"' -g -O2 -c -o gen_riscv64_tables_h-gen_tables.o `test -f 'gen_tables.c' || echo './'`gen_tables.c
gcc -DHAVE_CONFIG_H -I. -I..  -I. -I.. -I../auparse -I../common  '-DTABLE_H="riscv32_table.h"' -g -O2 -c -o gen_riscv32_tables_h-gen_tables.o `test -f 'gen_tables.c' || echo './'`gen_tables.c
...
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc '-DTABLE_H="riscv32_table.h"' -g -O2   -o gen_riscv32_tables_h gen_riscv32_tables_h-gen_tables.o
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc '-DTABLE_H="arm_table.h"' -g -O2   -o gen_arm_tables_h gen_arm_tables_h-gen_tables.o
libtool: link: gcc -DTABLE_H=\"x86_64_table.h\" -g -O2 -o gen_x86_64_tables_h gen_x86_64_tables_h-gen_tables.o
./gen_permtabs_h --lowercase --i2s --s2i perm > permtabs.h
libtool: link: gcc -DTABLE_H=\"aarch64_table.h\" -g -O2 -o gen_aarch64_tables_h gen_aarch64_tables_h-gen_tables.o
./gen_s390_tables_h --lowercase --i2s --s2i s390_syscall > s390_tables.h
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc '-DTABLE_H="uringop_table.h"' -g -O2   -o gen_uringop_tables_h gen_uringop_tables_h-gen_tables.o
./gen_s390x_tables_h --lowercase --i2s --s2i s390x_syscall > s390x_tables.h
libtool: link: gcc -DTABLE_H=\"flagtab.h\" -g -O2 -o gen_flagtabs_h gen_flagtabs_h-gen_tables.o
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc '-DTABLE_H="riscv64_table.h"' -g -O2   -o gen_riscv64_tables_h gen_riscv64_tables_h-gen_tables.o
./gen_ppc_tables_h --lowercase --i2s --s2i ppc_syscall > ppc_tables.h
libtool: link: gcc -DTABLE_H=\"riscv32_table.h\" -g -O2 -o gen_riscv32_tables_h gen_riscv32_tables_h-gen_tables.o
./gen_x86_64_tables_h --lowercase --i2s --s2i x86_64_syscall > x86_64_tables.h
libtool: link: gcc -DTABLE_H=\"arm_table.h\" -g -O2 -o gen_arm_tables_h gen_arm_tables_h-gen_tables.o
./gen_aarch64_tables_h --lowercase --i2s --s2i aarch64_syscall > aarch64_tables.h
./gen_flagtabs_h --lowercase --i2s --s2i flag > flagtabs.h
libtool: link: gcc -DTABLE_H=\"uringop_table.h\" -g -O2 -o gen_uringop_tables_h gen_uringop_tables_h-gen_tables.o
./gen_riscv32_tables_h --lowercase --i2s --s2i riscv32_syscall > riscv32_tables.h
./gen_arm_tables_h --lowercase --i2s --s2i arm_syscall > arm_tables.h
libtool: link: gcc -DTABLE_H=\"riscv64_table.h\" -g -O2 -o gen_riscv64_tables_h gen_riscv64_tables_h-gen_tables.o
./gen_uringop_tables_h --lowercase --i2s --s2i uringop > uringop_tables.h
./gen_riscv64_tables_h --lowercase --i2s --s2i riscv64_syscall > riscv64_tables.h
```

Also please adjust the commit message if you do this unconditionally.
