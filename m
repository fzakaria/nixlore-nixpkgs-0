From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.11.3 -> 0.11.4
Date: Tue, 31 Mar 2026 11:35:27 +0000
Message-ID: <499552.c4161985768@nixpkgs.nixlore.dev>
In-Reply-To: <499552@nixpkgs.nixlore.dev>
References: <499552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499552#issuecomment-4161985768
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499552`
Commit: [`13b202fb25f0902be35687fc3351d44db508d3ca`](https://github.com/NixOS/nixpkgs/commit/13b202fb25f0902be35687fc3351d44db508d3ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13b202fb25f0902be35687fc3351d44db508d3ca..pull/499552/head))
Merge: [`fc66c7ca4e1eed3925281131abfe6eb5ff905729`](https://github.com/NixOS/nixpkgs/commit/fc66c7ca4e1eed3925281131abfe6eb5ff905729)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/23795038219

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
<pre>*** src/flash.c
src/main.c: In function &#x27;main&#x27;:
src/main.c:55:5: error: too many arguments to function &#x27;device_init&#x27;; expected 0, have 2
   55 |     device_init(argc, argv);
      |     ^~~~~~~~~~~ ~~~~
In file included from src/app.h:11,
                 from ../../fido2/log.h:11,
                 from src/main.c:18:
src/solo.h:4:6: note: declared here
    4 | void device_init();
      |      ^~~~~~~~~~~
make[1]: *** [build/application.mk:67: src/main.o] Error 1
make[1]: *** Waiting for unfinished jobs....
src/flash.c: In function &#x27;flash_option_bytes_init&#x27;:
src/flash.c:48:12: warning: #warning &quot;ROP==2 enabled&quot; [-Wcpp]
   48 |           #warning &quot;ROP==2 enabled&quot;
      |            ^~~~~~~
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 4 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist

---

Error logs: `aarch64-linux`

nitrokey-fido2-firmware
<pre>*** src/flash.c
src/main.c: In function &#x27;main&#x27;:
src/main.c:55:5: error: too many arguments to function &#x27;device_init&#x27;; expected 0, have 2
   55 |     device_init(argc, argv);
      |     ^~~~~~~~~~~ ~~~~
In file included from src/app.h:11,
                 from ../../fido2/log.h:11,
                 from src/main.c:18:
src/solo.h:4:6: note: declared here
    4 | void device_init();
      |      ^~~~~~~~~~~
make[1]: *** [build/application.mk:66: src/main.o] Error 1
make[1]: *** Waiting for unfinished jobs....
src/flash.c: In function &#x27;flash_option_bytes_init&#x27;:
src/flash.c:48:12: warning: #warning &quot;ROP==2 enabled&quot; [-Wcpp]
   48 |           #warning &quot;ROP==2 enabled&quot;
      |            ^~~~~~~
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 4 packages built:

- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python314Packages.pynitrokey
- python314Packages.pynitrokey.dist

---

Error logs: `aarch64-darwin`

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
make[1]: Leaving directory &#x27;/nix/build/nix-11754-806865027/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>
