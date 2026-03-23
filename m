From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.11.3 -> 0.11.4
Date: Mon, 23 Mar 2026 09:31:42 +0000
Message-ID: <499552.r3990426968@nixpkgs.nixlore.dev>
In-Reply-To: <499552@nixpkgs.nixlore.dev>
References: <499552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499552#pullrequestreview-3990426968
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nitrokey-fido2-firmware build failure is already known from Hydra. Unrelated to this change.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499552`
Commit: `13b202fb25f0902be35687fc3351d44db508d3ca`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 4 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>                 from lib/usbd/usbd_conf.h:48,
                 from lib/usbd/usbd_def.h:55,
                 from src/device.c:8:
In function &#x27;__set_MSP&#x27;,
    inlined from &#x27;boot_st_bootloader&#x27; at src/device.c:978:5:
src/cmsis/core_cm4.h:93:28: warning: listing the stack pointer register &#x27;sp&#x27; in a clobber list is deprecated [-Wdeprecated]
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
src/cmsis/core_cm4.h:93:28: note: the value of the stack pointer after an &#x27;asm&#x27; statement must be the same as it was before the statement
   93 |   #define __ASM            __asm                                      /*!&lt; asm keyword for GNU Compiler */
      |                            ^~~~~
src/cmsis/cmsis_gcc.h:190:3: note: in expansion of macro &#x27;__ASM&#x27;
  190 |   __ASM volatile (&quot;MSR msp, %0\n&quot; : : &quot;r&quot; (topOfMainStack) : &quot;sp&quot;);
      |   ^~~~~
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
