From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: fix cross-compilation by using host python
Date: Sun, 17 Aug 2025 20:44:13 +0000
Message-ID: <431462.c3194640432@nixpkgs.nixlore.dev>
In-Reply-To: <431462@nixpkgs.nixlore.dev>
References: <431462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431462#issuecomment-3194640432
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A pkgsCross.aarch64-multiplatform.emscripten
error: builder for '/nix/store/fb1295l4lb0dn3pjp1is25324cc35v0n-emscripten-aarch64-unknown-linux-gnu-4.0.11.drv' failed with exit code 126;
       last 30 log lines:
       > ./emscan-deps.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./emranlib.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./emprofile: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emnm: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emmake.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./emdwp: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emconfigure.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./embuilder.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./emar.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./em-config.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./em++.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3"
       > ./emcc: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./em++: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emsymbolizer: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emstrip: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emsize: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emscons: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emscan-deps: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emrun: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emranlib: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emmake: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emconfigure: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emcmake: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./embuilder: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./emar: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./em-config: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > ./bootstrap: interpreter directive changed from "#!/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
       > Running phase: installPhase
       > /build /build/source
       > /nix/store/cq7rc6c94panh2iql7f6l324mj4r8xri-emscripten-aarch64-unknown-linux-gnu-4.0.11/share/emscripten/emcc: line 36: /nix/store/ds6al5mill8ay2ain1kv5m13sfyjsdr1-python3-aarch64-unknown-linux-gnu-3.13.5/bin/python: cannot execute binary file: Exec format error
       For full logs, run:
         nix log /nix/store/fb1295l4lb0dn3pjp1is25324cc35v0n-emscripten-aarch64-unknown-linux-gnu-4.0.11.drv
```

the change itself looks pretty reasonable though: is there some other target i can build to see how it improves things?
