From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uae: compilation error
Date: Mon, 03 Feb 2025 23:07:30 +0000
Message-ID: <378733.c2632381270@nixpkgs.nixlore.dev>
In-Reply-To: <378733@nixpkgs.nixlore.dev>
References: <378733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378733#issuecomment-2632381270
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly the error in the issue log is not the only one.
We can get past that error by either ignoring it
with "-Wno-implicit-function-declaration" in NIX_CFLAGS_COMPILE
or patching main.c to include "drawing.h"
(I don't know if the second option would have a positive or negative effect)

but after that I get
```
make -C tools gencpu
make[2]: Entering directory '/build/uae-0.8.29/src/tools'
make[2]: *** No rule to make target 'gencpu'.  Stop.
make[2]: Leaving directory '/build/uae-0.8.29/src/tools'
make[1]: *** [Makefile:117: tools/gencpu] Error 2
make[1]: Leaving directory '/build/uae-0.8.29/src'
make: *** [Makefile:23: all] Error 2
```
