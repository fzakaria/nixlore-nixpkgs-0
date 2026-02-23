From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.11.2 -> 0.11.3
Date: Mon, 23 Feb 2026 17:19:22 +0000
Message-ID: <482883.r3842434578@nixpkgs.nixlore.dev>
In-Reply-To: <482883@nixpkgs.nixlore.dev>
References: <482883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482883#pullrequestreview-3842434578
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good on aarch64 too! (same failure as before this PR here)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482883`
Commit: `51a9e7a2f9ab8d0b74e6ea04b845f22a2dc0d5e4`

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
make[1]: *** [build/application.mk:67: src/main.o] Error 1
make[1]: *** Waiting for unfinished jobs....
src/flash.c: In function &#x27;flash_option_bytes_init&#x27;:
src/flash.c:48:12: warning: #warning &quot;ROP==2 enabled&quot; [-Wcpp]
   48 |           #warning &quot;ROP==2 enabled&quot;
      |            ^~~~~~~
make[1]: Leaving directory &#x27;/build/source/targets/stm32l432&#x27;
test -f solo.hex || false
make: *** [Makefile:46: firmware] Error 1</pre>

Reviewed-by: neobrain <neobrain@users.noreply.github.com>
