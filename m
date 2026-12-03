From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix msp430 to use -Os instead of -O2 during cross compilation
Date: Thu, 03 Dec 2026 10:42:02 +0000
Message-ID: <597015.c7375632756@nixpkgs.nixlore.dev>
In-Reply-To: <597015@nixpkgs.nixlore.dev>
References: <597015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597015#issuecomment-7375632756
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs on msp430 alone:
```
nix-repl> pkgsCross.msp430.stdenv.cc.cc.EXTRA_FLAGS_FOR_TARGET
"-Os -idirafter /nix/store/k721py5l3rc7aqgwan759rypp666z827-msp430-newlib-4.6.0.20260123/msp430-elf/include -B/nix/store/k721py5l3rc7aqgwan759rypp666z827-msp430-newlib-4.6.0.20260123/msp430-elf/lib"
```
nixpkgs on other architecture:
```
nix-repl> pkgsCross.aarch64-multiplatform.stdenv.cc.cc.EXTRA_FLAGS_FOR_TARGET
"-O2 -idirafter /nix/store/7sggxn9f5fd9dc65inkfdx6i141bjayp-glibc-aarch64-unknown-linux-gnu-2.44-57-dev/include -B/nix/store/5rmxdm6q3hnhafqijkzwpkwji117x0id-glibc-aarch64-unknown-linux-gnu-2.44-57/lib"
```
test C files for msp430:
```
cancel@nixos ~> cat msp430.c
#include <stdio.h>
#include <string.h>

int main(void) {
    char buf[32];
    strcpy(buf, "hello msp430");
    printf("%s\n", buf);
    return 0;
}
cancel@nixos ~> result/bin/msp430-elf-gcc -msim msp430.c -o blink.elf
/nix/store/a2656b98pd0ramgz6vgjsi6h719gq511-msp430-elf-binutils-2.46/bin/msp430-elf-ld.bfd: warning: blink.elf has a LOAD segment with RWX permissions
cancel@nixos ~> file blink.elf
blink.elf: ELF 32-bit LSB executable, TI msp430, version 1 (embedded), statically linked, with debug_info, not stripped
```
