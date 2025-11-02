From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build for musl
Date: Sun, 02 Nov 2025 23:01:59 +0000
Message-ID: <457908.c3478458878@nixpkgs.nixlore.dev>
In-Reply-To: <457908@nixpkgs.nixlore.dev>
References: <457908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457908#issuecomment-3478458878
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing a failure for non-pkgsMusl valgrind on `x86_64-linux` with this applied.
```
getdents_filter.c:17:5: error: unknown type name 'uint64_t'
   17 |     uint64_t d_ino;
      |     ^~~~~~~~
getdents_filter.c:14:1: note: 'uint64_t' is defined in header '<stdint.h>'; this is probably fixable by adding '#include <stdint.h>'
   13 | #include <sys/syscall.h>
  +++ |+#include <stdint.h>
   14 | #include <sys/types.h>
make[5]: *** [Makefile:920: getdents_filter.o] Error 1
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457908 --package pkgsMusl.valgrind --package valgrind`
Commit: `2878a4f05245408c3acfbb7f615e7319a4b49b5d`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- valgrind
- valgrind.debug (valgrind.debug.debug, valgrind.debug.dev, valgrind.debug.doc, valgrind.debug.man)
- valgrind.dev (valgrind.dev.debug, valgrind.dev.dev, valgrind.dev.doc, valgrind.dev.man)
- valgrind.doc (valgrind.doc.debug, valgrind.doc.dev, valgrind.doc.doc, valgrind.doc.man)
- valgrind.man (valgrind.man.debug, valgrind.man.dev, valgrind.man.doc, valgrind.man.man)

  :white_check_mark: 5 packages built:

- pkgsMusl.valgrind
- pkgsMusl.valgrind.debug (pkgsMusl.valgrind.debug.debug, pkgsMusl.valgrind.debug.dev, pkgsMusl.valgrind.debug.doc, pkgsMusl.valgrind.debug.man)
- pkgsMusl.valgrind.dev (pkgsMusl.valgrind.dev.debug, pkgsMusl.valgrind.dev.dev, pkgsMusl.valgrind.dev.doc, pkgsMusl.valgrind.dev.man)
- pkgsMusl.valgrind.doc (pkgsMusl.valgrind.doc.debug, pkgsMusl.valgrind.doc.dev, pkgsMusl.valgrind.doc.doc, pkgsMusl.valgrind.doc.man)
- pkgsMusl.valgrind.man (pkgsMusl.valgrind.man.debug, pkgsMusl.valgrind.man.dev, pkgsMusl.valgrind.man.doc, pkgsMusl.valgrind.man.man)

---

Error logs: `x86_64-linux`

valgrind
<pre>mremap2.c:116:37: warning: array subscript 125000000 is outside array bounds of &#x27;int[1]&#x27; [-Warray-bounds=]
  116 |   dst_impossible = (char*)(&amp;alocal) + 500 * 1000 * 1000;
      |                    ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
mremap2.c:108:7: note: at offset 500000000 into object &#x27;alocal&#x27; of size 4
  108 |   int alocal, maymove, fixed, nsi, dstpossible;
      |       ^~~~~~
open_client.cpp: In function &#x27;int main(int, char**)&#x27;:
open_client.cpp:140:10: warning: ignoring return value of &#x27;int chdir(const char*)&#x27; declared with attribute &#x27;warn_unused_result&#x27; [-Wunused-result]
  140 |     chdir(&quot;..&quot;);
      |     ~~~~~^~~~~~
make[5]: Leaving directory &#x27;/build/valgrind-3.26.0/none/tests/linux&#x27;
make[4]: *** [Makefile:1046: check-am] Error 2
make[4]: Leaving directory &#x27;/build/valgrind-3.26.0/none/tests/linux&#x27;
make[3]: *** [Makefile:2453: check-recursive] Error 1
make[3]: Leaving directory &#x27;/build/valgrind-3.26.0/none/tests&#x27;
make[2]: *** [Makefile:1109: check-recursive] Error 1
make[2]: Leaving directory &#x27;/build/valgrind-3.26.0/none&#x27;
make[1]: *** [Makefile:938: check-recursive] Error 1
make[1]: Leaving directory &#x27;/build/valgrind-3.26.0&#x27;
make: *** [Makefile:1244: check] Error 2</pre>
