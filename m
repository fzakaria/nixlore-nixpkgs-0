From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix static build
Date: Fri, 15 Aug 2025 17:12:04 +0000
Message-ID: <433425.c3192218927@nixpkgs.nixlore.dev>
In-Reply-To: <433425@nixpkgs.nixlore.dev>
References: <433425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433425#issuecomment-3192218927
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433425 --package pkgsStatic.wayland --package wayland`
Commit: `1a84f25919bcfa38926999f04fd774054c24fcbc`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- pkgsStatic.wayland
- pkgsStatic.wayland.debug (pkgsStatic.wayland.debug.debug, pkgsStatic.wayland.debug.dev)
- pkgsStatic.wayland.dev (pkgsStatic.wayland.dev.debug, pkgsStatic.wayland.dev.dev)
- wayland
- wayland.debug (wayland.debug.debug, wayland.debug.dev, wayland.debug.doc, wayland.debug.man)
- wayland.dev (wayland.dev.debug, wayland.dev.dev, wayland.dev.doc, wayland.dev.man)
- wayland.doc (wayland.doc.debug, wayland.doc.dev, wayland.doc.doc, wayland.doc.man)
- wayland.man (wayland.man.debug, wayland.man.dev, wayland.man.doc, wayland.man.man)

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- pkgsStatic.wayland
- pkgsStatic.wayland.debug (pkgsStatic.wayland.debug.debug, pkgsStatic.wayland.debug.dev)
- pkgsStatic.wayland.dev (pkgsStatic.wayland.dev.debug, pkgsStatic.wayland.dev.dev)
- wayland
- wayland.debug (wayland.debug.debug, wayland.debug.dev, wayland.debug.doc, wayland.debug.man)
- wayland.dev (wayland.dev.debug, wayland.dev.dev, wayland.dev.doc, wayland.dev.man)
- wayland.doc (wayland.doc.debug, wayland.doc.dev, wayland.doc.doc, wayland.doc.man)
- wayland.man (wayland.man.debug, wayland.man.dev, wayland.man.doc, wayland.man.man)

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- pkgsStatic.wayland
- pkgsStatic.wayland.dev (pkgsStatic.wayland.dev.dev)
- wayland
- wayland.dev (wayland.dev.dev, wayland.dev.doc, wayland.dev.man)
- wayland.doc (wayland.doc.dev, wayland.doc.doc, wayland.doc.man)
- wayland.man (wayland.man.dev, wayland.man.doc, wayland.man.man)

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- pkgsStatic.wayland
- pkgsStatic.wayland.dev (pkgsStatic.wayland.dev.dev)
- wayland
- wayland.dev (wayland.dev.dev, wayland.dev.doc, wayland.dev.man)
- wayland.doc (wayland.doc.dev, wayland.doc.doc, wayland.doc.man)
- wayland.man (wayland.man.dev, wayland.man.doc, wayland.man.man)

---

Error logs: `x86_64-darwin`

pkgsStatic.wayland
<pre>      |                     ^~~~~~~
../src/wayland-shm.c:361:6: warning: unused variable 'seals' [-Wunused-variable]
  361 |         int seals;
      |             ^~~~~
2 warnings generated.
[12/24] Compiling C object src/libwayland-client.a.p/meson-generated_.._wayland-protocol.c.o
[13/24] Compiling C object src/libwayland-server.a.p/event-loop.c.o
[14/24] Compiling C object src/libwayland-client.a.p/wayland-client.c.o
FAILED: src/libwayland-client.a.p/wayland-client.c.o
x86_64-apple-darwin-clang -Isrc/libwayland-client.a.p -Isrc -I../src -I. -I.. -I/nix/store/0a4xj8bn9zgz4yhwa9ybr377mb8w8k1v-epoll-shim-static-x86_64-apple-darwin-0.0.20240608/include/libepoll-shim -I/nix/store/19fxmj1kz2x5yizs768y3nyzjx9d407m-libffi-static-x86_64-apple-darwin-39-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c99 -Wno-unused-parameter -Wstrict-prototypes -Wmissing-prototypes -fvisibility=hidden -MD -MQ src/libwayland-client.a.p/wayland-client.c.o -MF src/libwayland-client.a.p/wayland-client.c.o.d -o src/libwayland-client.a.p/wayland-client.c.o -c ../src/wayland-client.c
../src/wayland-client.c:2006:9: error: call to undeclared function 'ppoll'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 2006 |                 ret = ppoll(pfd, 1, remaining_timeout, NULL);
      |                       ^
../src/wayland-client.c:2006:9: note: did you mean 'poll'?
/nix/store/8zm16206rlcmp8p7iq8dap6pj1gmpiqw-apple-sdk-static-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/poll.h:113:12: note: 'poll' declared here
  113 | extern int poll(struct pollfd *, nfds_t, int) __DARWIN_ALIAS_C(poll);
      |            ^
1 error generated.
[15/24] Compiling C object cursor/libwayland-cursor.a.p/wayland-cursor.c.o
ninja: build stopped: subcommand failed.</pre>

wayland
<pre>	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
[11/44] Linking static target src/libwayland-util.a
[12/44] Linking static target src/libwayland-private.a
[13/44] Compiling C object src/libwayland-client.0.dylib.p/meson-generated_.._wayland-protocol.c.o
[14/44] Compiling C object src/libwayland-client.0.dylib.p/wayland-client.c.o
FAILED: src/libwayland-client.0.dylib.p/wayland-client.c.o
clang -Isrc/libwayland-client.0.dylib.p -Isrc -I../src -I. -I.. -I/nix/store/478k6b5g36vw6xiab2n7x4v7j4lfp91h-epoll-shim-0.0.20240608/include/libepoll-shim -I/nix/store/c0hihm2300ykif058aglvx49r70s639s-libffi-39-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c99 -Wno-unused-parameter -Wstrict-prototypes -Wmissing-prototypes -fvisibility=hidden -MD -MQ src/libwayland-client.0.dylib.p/wayland-client.c.o -MF src/libwayland-client.0.dylib.p/wayland-client.c.o.d -o src/libwayland-client.0.dylib.p/wayland-client.c.o -c ../src/wayland-client.c
../src/wayland-client.c:2006:9: error: call to undeclared function 'ppoll'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 2006 |                 ret = ppoll(pfd, 1, remaining_timeout, NULL);
      |                       ^
../src/wayland-client.c:2006:9: note: did you mean 'poll'?
/nix/store/dhsiqlyqr4y70maz7dsqfsn5f9k5f8nr-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/poll.h:113:12: note: 'poll' declared here
  113 | extern int poll(struct pollfd *, nfds_t, int) __DARWIN_ALIAS_C(poll);
      |            ^
1 error generated.
[15/44] Generating doc/doxygen/xml/Client/xml-Client-doc with a custom command
warning: Tag 'HTML_TIMESTAMP' at line 8 of file '-' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-darwin`

pkgsStatic.wayland
<pre>../src/wayland-shm.c:361:6: warning: unused variable 'seals' [-Wunused-variable]
  361 |         int seals;
      |             ^~~~~
2 warnings generated.
[11/24] Compiling C object src/libwayland-server.a.p/event-loop.c.o
[12/24] Compiling C object src/libwayland-server.a.p/wayland-server.c.o
[13/24] Compiling C object src/libwayland-client.a.p/meson-generated_.._wayland-protocol.c.o
[14/24] Compiling C object src/libwayland-client.a.p/wayland-client.c.o
FAILED: src/libwayland-client.a.p/wayland-client.c.o
arm64-apple-darwin-clang -Isrc/libwayland-client.a.p -Isrc -I../src -I. -I.. -I/nix/store/fw7adjf70azf71l4zgmijhhgly14akk9-epoll-shim-static-arm64-apple-darwin-0.0.20240608/include/libepoll-shim -I/nix/store/j5d3dcn8dqrkqhp5248yv2kldj8j6r47-libffi-static-arm64-apple-darwin-39-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c99 -Wno-unused-parameter -Wstrict-prototypes -Wmissing-prototypes -fvisibility=hidden -MD -MQ src/libwayland-client.a.p/wayland-client.c.o -MF src/libwayland-client.a.p/wayland-client.c.o.d -o src/libwayland-client.a.p/wayland-client.c.o -c ../src/wayland-client.c
../src/wayland-client.c:2006:9: error: call to undeclared function 'ppoll'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 2006 |                 ret = ppoll(pfd, 1, remaining_timeout, NULL);
      |                       ^
../src/wayland-client.c:2006:9: note: did you mean 'poll'?
/nix/store/pzw18y3hh8mjx3fl2gfaic1yla14av9q-apple-sdk-static-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/poll.h:113:12: note: 'poll' declared here
  113 | extern int poll(struct pollfd *, nfds_t, int) __DARWIN_ALIAS_C(poll);
      |            ^
1 error generated.
[15/24] Compiling C object cursor/libwayland-cursor.a.p/wayland-cursor.c.o
ninja: build stopped: subcommand failed.</pre>

wayland
<pre>	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
[11/44] Linking static target src/libwayland-util.a
[12/44] Linking static target src/libwayland-private.a
[13/44] Compiling C object src/libwayland-client.0.dylib.p/meson-generated_.._wayland-protocol.c.o
[14/44] Compiling C object src/libwayland-client.0.dylib.p/wayland-client.c.o
FAILED: src/libwayland-client.0.dylib.p/wayland-client.c.o
clang -Isrc/libwayland-client.0.dylib.p -Isrc -I../src -I. -I.. -I/nix/store/kmrf2b123h7s9jc4f8ydv4fv64wdidpp-epoll-shim-0.0.20240608/include/libepoll-shim -I/nix/store/j60kxxvpmxbplqw7820fj7gg1sf0nsbn-libffi-39-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=c99 -Wno-unused-parameter -Wstrict-prototypes -Wmissing-prototypes -fvisibility=hidden -MD -MQ src/libwayland-client.0.dylib.p/wayland-client.c.o -MF src/libwayland-client.0.dylib.p/wayland-client.c.o.d -o src/libwayland-client.0.dylib.p/wayland-client.c.o -c ../src/wayland-client.c
../src/wayland-client.c:2006:9: error: call to undeclared function 'ppoll'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 2006 |                 ret = ppoll(pfd, 1, remaining_timeout, NULL);
      |                       ^
../src/wayland-client.c:2006:9: note: did you mean 'poll'?
/nix/store/hjmg118wbm4fkdinkxvvvd9y6m2rbf5a-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/poll.h:113:12: note: 'poll' declared here
  113 | extern int poll(struct pollfd *, nfds_t, int) __DARWIN_ALIAS_C(poll);
      |            ^
1 error generated.
[15/44] Generating doc/doxygen/xml/Client/xml-Client-doc with a custom command
warning: Tag 'HTML_TIMESTAMP' at line 8 of file '-' has become obsolete.
         To avoid this warning please remove this line from your configuration file or upgrade it using "doxygen -u"
ninja: build stopped: subcommand failed.</pre>
