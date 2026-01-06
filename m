From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvgm: 0-unstable-2025-12-15 -> 0-unstable-2025-12-26
Date: Tue, 06 Jan 2026 23:42:20 +0000
Message-ID: <475300.c3716747068@nixpkgs.nixlore.dev>
In-Reply-To: <475300@nixpkgs.nixlore.dev>
References: <475300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475300#issuecomment-3716747068
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475300`
Commit: `e0eb73905c66f1e3f3562e327045bc77d849c38e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mmlgui

  :white_check_mark: 6 packages built:

- fmtoy
- fooyin
- libvgm
- libvgm.dev
- nixpkgs-manual
- vgmplay-libvgm

---

Error logs: `x86_64-linux`

mmlgui
<pre>src/vgm.cpp:369:29: error: &#x27;buffer_pos&#x27; was not declared in this scope
  369 |                 *(char16_t*)buffer_pos = *source;
      |                             ^~~~~~~~~~
src/vgm.cpp:374:9: error: &#x27;buffer_pos&#x27; was not declared in this scope
  374 |         buffer_pos += 2; // 0x00, 0x00 double null-terminator
      |         ^~~~~~~~~~
src/vgm.cpp:349:14: warning: unused variable &#x27;l&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  349 |         long l;
      |              ^
src/vgm.cpp: At global scope:
src/vgm.cpp:378:6: error: variable or field &#x27;reserve&#x27; declared void
  378 | void VGM_Writer::reserve(uint32_t bytes)
      |      ^~~~~~~~~~
src/vgm.cpp:378:26: error: &#x27;uint32_t&#x27; was not declared in this scope
  378 | void VGM_Writer::reserve(uint32_t bytes)
      |                          ^~~~~~~~
src/vgm.cpp:378:26: note: &#x27;uint32_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
make[1]: *** [Makefile:79: obj/release/vgm.o] Error 1
make[1]: Leaving directory &#x27;/build/source/ctrmml&#x27;
make: *** [Makefile:86: ctrmml/lib/libctrmml.a] Error 2</pre>

---

`mmlgui` has GCC15 issues, unrelated to `libvgm`.
