From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.X11XCB: fix runtime errors
Date: Sun, 21 Dec 2025 01:51:12 +0000
Message-ID: <472854.c3678348096@nixpkgs.nixlore.dev>
In-Reply-To: <472854@nixpkgs.nixlore.dev>
References: <472854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472854#issuecomment-3678348096
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472854`
Commit: `bd06ff7cf1cc73e047e5a3a64af062cd6e9174e6`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- flashfocus
- flashfocus.dist
- nwg-panel
- nwg-panel.dist
- polybarFull

  :white_check_mark: 43 packages built:

- autotiling
- autotiling.dist
- i3
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-layout-manager
- i3-resurrect
- i3-resurrect.dist
- i3-rounded
- i3-rounded.debug
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3.debug
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- kitti3
- kitti3.dist
- nwg-displays
- nwg-displays.dist
- nwg-wrapper
- nwg-wrapper.dist
- perlPackages.X11XCB (perl5Packages.X11XCB)
- perlPackages.X11XCB.devdoc (perl5Packages.X11XCB.devdoc)
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- python314Packages.powerline
- python314Packages.powerline.dist
- python314Packages.py3status
- python314Packages.py3status.dist
- raiseorlaunch
- raiseorlaunch.dist
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- xkb-switch-i3

---

Error logs: `x86_64-linux`

polybarFull
<pre>   28 |   vector&lt;uint8_t&gt; encode(const type_t type, const string&amp; payload) {
      |                 ^
/build/source/src/ipc/encoder.cpp:28:17: error: template argument 2 is invalid
/build/source/src/ipc/encoder.cpp:28:32: error: &#x27;type_t&#x27; does not name a type; did you mean &#x27;time_t&#x27;?
   28 |   vector&lt;uint8_t&gt; encode(const type_t type, const string&amp; payload) {
      |                                ^~~~~~
      |                                time_t
make[2]: *** [bin/CMakeFiles/poly.dir/build.make:401: bin/CMakeFiles/poly.dir/ipc/encoder.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/ipc/util.cpp:9:
/build/source/include/utils/string.hpp:48:3: error: &#x27;uint32_t&#x27; does not name a type
   48 |   uint32_t codepoint{0};
      |   ^~~~~~~~
/build/source/include/utils/string.hpp:4:1: note: &#x27;uint32_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
    3 | #include &lt;sstream&gt;
  +++ |+#include &lt;cstdint&gt;
    4 |
make[2]: *** [bin/CMakeFiles/poly.dir/build.make:415: bin/CMakeFiles/poly.dir/ipc/util.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:663: bin/CMakeFiles/poly.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---

`flashfocus` failed on `netcat-openbsd` because of gcc15
`nwg-panel` failed on `xcur2png` because of gcc15
`polybarFull` failed because of gcc15

All seem unrelated.
