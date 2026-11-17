From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wla-dx: fix license, add changelog and install check
Date: Tue, 17 Nov 2026 08:43:31 +0000
Message-ID: <589068.rc4597197793@nixpkgs.nixlore.dev>
In-Reply-To: <589068.rc4589938391@nixpkgs.nixlore.dev>
References: <589068@nixpkgs.nixlore.dev> <589068.rc4589938391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589068#discussion_r4597197793
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wla-dx/package.nix b/pkgs/by-name/wl/wla-dx/package.nix
> @@ -27,10 +27,22 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  doInstallCheck = true;
> +
> +  # Running an assembler without arguments prints its banner, which includes the version

it now runs a loop over all 19 assemblers during the install check
```bash
Running phase: installCheckPhase
---                 WLA 6502 Macro Assembler v10.7                 ---
                   $VER: wla-6502 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6502 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6502 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6502 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA W65816 Macro Assembler v10.7                ---
                   $VER: wla-65816 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65816 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65816 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65816 -D VER=1 -D TWO=2 -v -o main.o main.asm
---               WLA WDC65C02 Macro Assembler v10.7               ---
                   $VER: wla-65c02 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65c02 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65c02 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65c02 -D VER=1 -D TWO=2 -v -o main.o main.asm
---              WLA CSG65CE02 Macro Assembler v10.7               ---
                  $VER: wla-65ce02 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65ce02 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65ce02 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-65ce02 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA MC6800 Macro Assembler v10.7                ---
                   $VER: wla-6800 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6800 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6800 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6800 -D VER=1 -D TWO=2 -v -o main.o main.asm
---               WLA MC68000 Macro Assembler v10.7                ---
                   $VER: wla-68000 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-68000 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-68000 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-68000 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA MC6801 Macro Assembler v10.7                ---
                   $VER: wla-6801 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6801 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6801 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6801 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA MC6809 Macro Assembler v10.7                ---
                   $VER: wla-6809 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6809 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6809 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-6809 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA I8008 Macro Assembler v10.7                 ---
                   $VER: wla-8008 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-8008 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-8008 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-8008 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA I8080 Macro Assembler v10.7                 ---
                   $VER: wla-8080 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-8080 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-8080 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-8080 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                 WLA Cx4 Macro Assembler v10.7                  ---
                    $VER: wla-cx4 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-cx4 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-cx4 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-cx4 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                 WLA eZ80 Macro Assembler v10.7                 ---
                   $VER: wla-ez80 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-ez80 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-ez80 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-ez80 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA GB-Z80 Macro Assembler v10.7                ---
                    $VER: wla-gb 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-gb [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-gb -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-gb -D VER=1 -D TWO=2 -v -o main.o main.asm
---               WLA HUC6280 Macro Assembler v10.7                ---
                  $VER: wla-huc6280 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-huc6280 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-huc6280 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-huc6280 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                 WLA SH2 Macro Assembler v10.7                  ---
                    $VER: wla-sh2 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-sh2 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-sh2 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-sh2 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                WLA SPC700 Macro Assembler v10.7                ---
                  $VER: wla-spc700 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-spc700 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-spc700 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-spc700 -D VER=1 -D TWO=2 -v -o main.o main.asm
---               WLA SuperFX Macro Assembler v10.7                ---
                  $VER: wla-superfx 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-superfx [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-superfx -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-superfx -D VER=1 -D TWO=2 -v -o main.o main.asm
---                 WLA Z80 Macro Assembler v10.7                  ---
                    $VER: wla-z80 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-z80 [OPTIONS] <OUTPUT> <ASM FILE>
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-z80 -M -t -o main.o main.asm
/nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-z80 -D VER=1 -D TWO=2 -v -o main.o main.asm
---                 WLA Z80N Macro Assembler v10.7                 ---
                   $VER: wla-z80n 10.7 (28.6.2026)
USAGE: /nix/store/ay552nvlv2ivz7v3yvr1ld93398jzi08-wla-dx-10.7/bin/wla-z80n [OPTIONS] <OUTPUT> <ASM FILE>
```
