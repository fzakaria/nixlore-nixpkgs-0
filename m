From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] xorg.xf86video{glide,glint,newport,tga,wsfb}: remove broken xorg video drivers packages && xorg.xf86video{ark,geode,i128,s3virge,v4l,vodoo}: don't mark as broken anymore
Date: Sat, 13 Dec 2025 01:05:07 +0000
Message-ID: <470311.c3648669545@nixpkgs.nixlore.dev>
In-Reply-To: <470311@nixpkgs.nixlore.dev>
References: <470311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470311#issuecomment-3648669545
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470311`
Commit: `67eae401d8e68c41577e5976d8347ab189a64214`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- xorg.xf86videoark
- xorg.xf86videogeode
- xorg.xf86videoi128
- xorg.xf86videos3virge

  :white_check_mark: 2 packages built:

- xorg.xf86videov4l
- xorg.xf86videovoodoo

---

Error logs: `aarch64-linux`

xorg.xf86videoark
<pre>make[2]: Entering directory &#x27;/build/xf86-video-ark-0.7.6/src&#x27;
  CC       ark_accel.lo
  CC       ark_driver.lo
ark_driver.c: In function &#x27;ARKPreInit&#x27;:
ark_driver.c:361:9: error: implicit declaration of function &#x27;outb&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  361 |         outb(PIOOFFSET + hwp-&gt;IOBase + 4, 0x11);
      |         ^~~~
ark_driver.c:362:15: error: implicit declaration of function &#x27;inb&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  362 |         tmp = inb(PIOOFFSET + hwp-&gt;IOBase + 5);
      |               ^~~
ark_driver.c: In function &#x27;ARKAdjustFrame&#x27;:
ark_driver.c:908:9: error: implicit declaration of function &#x27;outw&#x27;; did you mean &#x27;putw&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  908 |         outw(vgaIOBase + 4, (base &amp; 0x00ff00) | 0x0c);
      |         ^~~~
      |         putw
make[2]: *** [Makefile:493: ark_driver.lo] Error 1
make[2]: Leaving directory &#x27;/build/xf86-video-ark-0.7.6/src&#x27;
make[1]: *** [Makefile:444: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/xf86-video-ark-0.7.6&#x27;
make: *** [Makefile:376: all] Error 2</pre>

xorg.xf86videogeode
<pre>../src/cim/cim_defs.h:472:5: note: in expansion of macro &#x27;move_dw&#x27;
  472 |     move_dw (cim_cmd_ptr+ ((unsigned long)(offset)),                     \
      |     ^~~~~~~
../src/cim/cim_gp.c:2964:9: note: in expansion of macro &#x27;WRITE_COMMAND_STRING32&#x27;
 2964 |         WRITE_COMMAND_STRING32(8, mono_mask, srcoff, dword_count);
      |         ^~~~~~~~~~~~~~~~~~~~~~
../src/cim/cim_defs.h:457:3: error: output number 1 not directly addressable
  457 |   __asm__ __volatile__(                                 \
      |   ^~~~~~~
../src/cim/cim_defs.h:472:5: note: in expansion of macro &#x27;move_dw&#x27;
  472 |     move_dw (cim_cmd_ptr+ ((unsigned long)(offset)),                     \
      |     ^~~~~~~
../src/cim/cim_gp.c:2964:9: note: in expansion of macro &#x27;WRITE_COMMAND_STRING32&#x27;
 2964 |         WRITE_COMMAND_STRING32(8, mono_mask, srcoff, dword_count);
      |         ^~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:688: cimarron.lo] Error 1
make[2]: Leaving directory &#x27;/build/xf86-video-geode-2.18.1/src&#x27;
make[1]: *** [Makefile:465: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/xf86-video-geode-2.18.1&#x27;
make: *** [Makefile:397: all] Error 2</pre>

xorg.xf86videoi128
<pre>make[2]: Entering directory &#x27;/build/xf86-video-i128-1.4.1/src&#x27;
  CC       i128accel.lo
  CC       i128dga.lo
  CC       i128exa.lo
  CC       i128_driver.lo
  CC       i128IBMDAC.lo
i128_driver.c: In function &#x27;I128PreInit&#x27;:
i128_driver.c:652:25: error: implicit declaration of function &#x27;inl&#x27;; did you mean &#x27;ynl&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  652 |     pI128-&gt;io.rbase_g = inl(iobase)        &amp; 0xFFFFFF00;
      |                         ^~~
      |                         ynl
i128_driver.c:681:5: error: implicit declaration of function &#x27;outl&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  681 |     outl(iobase + 0x1C, pI128-&gt;io.config1);
      |     ^~~~
make[2]: *** [Makefile:507: i128_driver.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/xf86-video-i128-1.4.1/src&#x27;
make[1]: *** [Makefile:443: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/xf86-video-i128-1.4.1&#x27;
make: *** [Makefile:375: all] Error 2</pre>

xorg.xf86videos3virge
<pre>make[1]: Entering directory &#x27;/build/xf86-video-s3virge-1.11.1&#x27;
Making all in src
make[2]: Entering directory &#x27;/build/xf86-video-s3virge-1.11.1/src&#x27;
  CC       s3v_accel.lo
  CC       s3v_dga.lo
  CC       s3v_dac.lo
  CC       s3v_driver.lo
s3v_driver.c: In function &#x27;S3VEnableMmio&#x27;:
s3v_driver.c:3538:9: error: implicit declaration of function &#x27;inb&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3538 |   val = inb(PIOOffset + 0x3C3);               /*@@@EE*/
      |         ^~~
s3v_driver.c:3539:3: error: implicit declaration of function &#x27;outb&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3539 |   outb(PIOOffset + 0x3C3, val | 0x01);
      |   ^~~~
make[2]: *** [Makefile:516: s3v_driver.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/xf86-video-s3virge-1.11.1/src&#x27;
make[1]: *** [Makefile:445: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/xf86-video-s3virge-1.11.1&#x27;
make: *** [Makefile:377: all] Error 2</pre>
