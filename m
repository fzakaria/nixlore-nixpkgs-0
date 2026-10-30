From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.4.0-devel3-unstable-2026-09-08 -> 0.4.0-devel3-unstable-2026-10-27
Date: Fri, 30 Oct 2026 14:45:05 +0000
Message-ID: <580988.c6525551689@nixpkgs.nixlore.dev>
In-Reply-To: <580988@nixpkgs.nixlore.dev>
References: <580988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580988#issuecomment-6525551689
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer Closed this because the new rev (cb9c2c3) adds two test cases upstream marks as failing (akinomyoga/ble.sh#738), and they fail on aarch64-darwin.

`71.4% [section] ble/edit: 5/7 (2 fail, 0 crash, 0 skip)`
```
error: Cannot build '/nix/store/zfag0nw30cd2kckirzrq353s0jyng5kz-blesh-0.4.0-devel3-unstable-2026-10-27.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/b20kdxrsilh3xkzxfdy5yv9qn8d4fdzq-blesh-0.4.0-devel3-unstable-2026-10-27
       Last 25 log lines:
       > @@ -1 +1 @@
       > -x/y
       > +/
       >
       >  71.4% [section] ble/edit: 5/7 (2 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/syntax: 30/30 (0 fail, 0 crash, 0 skip)
       > (B
       >
       > (B(B
       > (B(B100.0% [section] ble/complete: 7/7 (0 fail, 0 crash, 0 skip)
       > (B
       > 100.0% [section] ble/keymap.vi/space: 2/2 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/cw: 30/30 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/search: 10/10 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/increment: 19/19 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/macro: 3/3 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/surround: 7/7 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/txtobj_quote_xmap: 45/45 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/txtobj_block_omap: 41/41 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/txtobj_block_xmap: 145/145 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/txtobj_word_omap: 79/79 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/txtobj_word_xmap: 34/34 (0 fail, 0 crash, 0 skip)
       > 100.0% [section] ble/keymap.vi/op.2018-02-22: 4/4 (0 fail, 0 crash, 0 skip)
       > ble.sh: The test log was saved to '/nix/var/nix/builds/nix-1795-2306750224/source/out/cache.d/351/test.20261030.142119.log(B'.
       > make: *** [GNUmakefile:323: check] Error 1
       For full logs, run:
         nix log /nix/store/zfag0nw30cd2kckirzrq353s0jyng5kz-blesh-0.4.0-devel3-unstable-2026-10-27.drv

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/580988
--------- Report for 'aarch64-darwin' ---------
1 package failed to build:
blesh
```
Linux only passes because `ps` is missing in the sandbox, so ble.sh fails to load and the tests never run there. Once upstream fixes this, I plan to ship the update together with adding procps to the check inputs.
