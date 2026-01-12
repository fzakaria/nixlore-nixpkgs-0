From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] gcc-arm-embedded: 14.3.rel1 -> 15.2.rel1
Date: Mon, 12 Jan 2026 18:50:04 +0000
Message-ID: <479324.c3740003488@nixpkgs.nixlore.dev>
In-Reply-To: <479324@nixpkgs.nixlore.dev>
References: <479324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479324#issuecomment-3740003488
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479324`
Commit: `fa38b5ef3d88bbf90a0a918f1de95132f06826c2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nitrokey-fido2-firmware

  :white_check_mark: 9 packages built:

- gcc-arm-embedded (gcc-arm-embedded-15)
- klipper-firmware
- klipper-flash
- nitrokey-pro-firmware
- numworks-epsilon
- opentx
- proxmark3
- qmk
- qmk.dist

---

Error logs: `x86_64-linux`

nitrokey-fido2-firmware
<pre>*** src/redirect.c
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
