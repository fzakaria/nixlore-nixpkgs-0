From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] soapyuhd: fix build
Date: Wed, 30 Sep 2026 17:59:00 +0000
Message-ID: <568744.c5916808193@nixpkgs.nixlore.dev>
In-Reply-To: <568744@nixpkgs.nixlore.dev>
References: <568744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568744#issuecomment-5916808193
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568744`
Commit: `1c0641a4ecf67fd224d1c6380a3d8bfe98cc7bd9`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- openwebrx
- haskellPackages.uhd

  ❌ 11 packages failed to build:

- dump1090-fa
- gnuradioPackages.osmosdr
- gnss-sdr
- gnuradioPackages.bladeRF
- gnuradioPackages.lora_sdr
- gnuradioPackages.gr-difi
- qradiolink
- gnuradio
- trunk-recorder
- gnuradioPackages.fosphor
- gr-dect2

  ✅ 22 packages built:

- rtl_433
- python313Packages.soapysdr-with-plugins
- soapysdr-with-plugins
- soapyuhd
- srsran
- dumphfdl
- uhd
- uhdMinimal
- python314Packages.soapysdr-with-plugins
- wmbusmeters
- suscan
- abracadabra
- cubicsdr
- welle-io
- gnuradioMinimal
- gqrx-gr-audio
- inspectrum
- sdrpp
- gqrx-portaudio
- sigdigger
- gqrx
- sdrangel

---

dump1090-fa
<pre>interactive.c:334:49: error: &#x27;%5d&#x27; directive output may be truncated writing between 5 and 11 bytes into a region of size 7 [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wformat-truncation-Werror=format-truncation=8;;]
  334 |                 snprintf(strFl, sizeof(strFl), &quot;%5d &quot;, convert_altitude(modeC * 100));
      |                                                 ^~~
interactive.c:334:48: note: directive argument in the range [-2147483648, 2147483644]
  334 |                 snprintf(strFl, sizeof(strFl), &quot;%5d &quot;, convert_altitude(modeC * 100));
      |                                                ^~~~~~
In file included from /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/stdio.h:974,
                 from dump1090.h:64,
                 from interactive.c:50:
In function &#x27;snprintf&#x27;,
    inlined from &#x27;interactiveShowData&#x27; at interactive.c:334:17:
/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/bits/stdio2.h:68:10: note: &#x27;__builtin___snprintf_chk&#x27; output between 7 and 13 bytes into a destination of size 7
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:206: interactive.o] Error 1</pre>
