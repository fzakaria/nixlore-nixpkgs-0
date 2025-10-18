From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.avr.buildPackages.gcc: build error e.g. in QMK as -fPIC and -fPIE are added per default
Date: Sat, 18 Oct 2025 12:18:35 +0000
Message-ID: <451396.c3418383151@nixpkgs.nixlore.dev>
In-Reply-To: <451396@nixpkgs.nixlore.dev>
References: <451396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451396#issuecomment-3418383151
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with simavr - if you try to `nix build nixpkgs/master#simavr`, it will fail:

```
error: builder for '/nix/store/8262ksrx9v8ijwpxblmm1wgry0b14zzs-simavr-1.7.drv' failed with exit code 2;
       last 25 log lines:
       > CORE cores/sim_tiny45.c
       > CORE cores/sim_tiny84.c
       > CORE cores/sim_tiny85.c
       > CORE cores/sim_tinyx4.c
       > CORE cores/sim_tinyx5.c
       > CORE cores/sim_usb162.c
       > AR obj-x86_64-unknown-linux-gnu/libsimavr.a
       > ar: `u' modifier ignored since `D' is the default (see `U')
       > SHARED obj-x86_64-unknown-linux-gnu/libsimavr.so.1
       > ln -sf libsimavr.so.1 obj-x86_64-unknown-linux-gnu/libsimavr.so
       > CC sim/run_avr.c
       > LD obj-x86_64-unknown-linux-gnu/run_avr.elf
       > ln -sf obj-x86_64-unknown-linux-gnu/run_avr.elf run_avr
       > make[2]: Leaving directory '/build/source/simavr'
       > make[1]: Leaving directory '/build/source/simavr'
       > make -C tests RELEASE=0
       > make[1]: Entering directory '/build/source/tests'
       > AVR-CC atmega2560_uart_echo.c
       > cc1: warning: '-fPIC' is not supported [-fPIC]
       > cc1: warning: '-fPIE' is not supported [-fPIE]
       > /nix/store/1n6hpbxm6j84czcxv9cs1llzfs5alca6-avr-binutils-2.44/bin/avr-ld: -pie not supported
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [../Makefile.common:161: atmega2560_uart_echo.axf] Error 1
       > make[1]: Leaving directory '/build/source/tests'
       > make: *** [Makefile:21: build-tests] Error 2
       For full logs, run:
         nix log /nix/store/8262ksrx9v8ijwpxblmm1wgry0b14zzs-simavr-1.7.drv
```
