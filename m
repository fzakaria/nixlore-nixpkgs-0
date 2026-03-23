From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {mumble, murmur}: fix build with Protobuf 34
Date: Mon, 23 Mar 2026 19:29:31 +0000
Message-ID: <501698.c4113172205@nixpkgs.nixlore.dev>
In-Reply-To: <501698@nixpkgs.nixlore.dev>
References: <501698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501698#issuecomment-4113172205
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501698`
Commit: [`46a9d23d5486e4b85a6b65d690d55bfa5b0778e6`](https://github.com/NixOS/nixpkgs/commit/46a9d23d5486e4b85a6b65d690d55bfa5b0778e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46a9d23d5486e4b85a6b65d690d55bfa5b0778e6..pull/501698/head))
Merge: [`473687afd79199c97ddc8916d30782aaff943216`](https://github.com/NixOS/nixpkgs/commit/473687afd79199c97ddc8916d30782aaff943216)

Logs: https://github.com/returntoreality/nixpkgs-review-gha/actions/runs/23455637953

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ioq3-scion
- quake3arena
- quake3arena-hires

  :white_check_mark: 7 packages built:

- ioquake3
- mumble
- mumble_overlay
- murmur
- quake3demo
- quake3demo-hires
- wahay

---

Error logs: `x86_64-linux`

ioq3-scion
<pre>code/tools/lcc/src/c.h:648:1: error: &#x27;constexpr&#x27; used with &#x27;extern&#x27;
  648 | extern Tree constexpr(int);
      | ^~~~~~
code/tools/lcc/src/c.h:648:23: error: expected identifier or &#x27;(&#x27; before &#x27;int&#x27;
  648 | extern Tree constexpr(int);
      |                       ^~~
make[2]: *** [Makefile:1791: build/release-linux-x86_64/tools/rcc/alloc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from code/tools/lcc/src/bind.c:1:
code/tools/lcc/src/c.h:648:1: error: &#x27;constexpr&#x27; used with &#x27;extern&#x27;
  648 | extern Tree constexpr(int);
      | ^~~~~~
code/tools/lcc/src/c.h:648:23: error: expected identifier or &#x27;(&#x27; before &#x27;int&#x27;
  648 | extern Tree constexpr(int);
      |                       ^~~
make[2]: *** [Makefile:1791: build/release-linux-x86_64/tools/rcc/bind.o] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:1639: targets] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1550: release] Error 2</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ioq3-scion
- quake3arena
- quake3arena-hires

  :white_check_mark: 6 packages built:

- ioquake3
- mumble
- murmur
- quake3demo
- quake3demo-hires
- wahay

---

Error logs: `aarch64-linux`

ioq3-scion
<pre>code/tools/lcc/src/c.h:648:1: error: &#x27;constexpr&#x27; used with &#x27;extern&#x27;
  648 | extern Tree constexpr(int);
      | ^~~~~~
code/tools/lcc/src/c.h:648:23: error: expected identifier or &#x27;(&#x27; before &#x27;int&#x27;
  648 | extern Tree constexpr(int);
      |                       ^~~
make[2]: *** [Makefile:1791: build/release-linux-arm64/tools/rcc/alloc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from code/tools/lcc/src/bind.c:1:
code/tools/lcc/src/c.h:648:1: error: &#x27;constexpr&#x27; used with &#x27;extern&#x27;
  648 | extern Tree constexpr(int);
      | ^~~~~~
code/tools/lcc/src/c.h:648:23: error: expected identifier or &#x27;(&#x27; before &#x27;int&#x27;
  648 | extern Tree constexpr(int);
      |                       ^~~
make[2]: *** [Makefile:1791: build/release-linux-arm64/tools/rcc/bind.o] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:1639: targets] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1550: release] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- ioq3-scion
- quake3arena
- quake3arena-hires

  :white_check_mark: 4 packages built:

- ioquake3
- mumble
- quake3demo
- quake3demo-hires

---

Error logs: `aarch64-darwin`

ioq3-scion
<pre>  &quot;_randombytes_buf&quot;, referenced from:
      _Netchan_InitSession in net_chan.o
  &quot;_sodium_base642bin&quot;, referenced from:
      _Netchan_InitSession in net_chan.o
  &quot;_sodium_bin2base64&quot;, referenced from:
      _CL_CheckForResend in cl_main.o
      _SV_Init in sv_init.o
  &quot;_sodium_increment&quot;, referenced from:
      _Netchan_SendEncrypted in net_chan.o
  &quot;_sodium_init&quot;, referenced from:
      _main in sys_main.o
  &quot;_sodium_memzero&quot;, referenced from:
      _CL_ConnectionlessPacket in cl_main.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-arm64/ioquake3.arm64] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-14642-1236709041/source&#x27;
make[1]: *** [Makefile:1639: targets] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-14642-1236709041/source&#x27;
make: *** [Makefile:1550: release] Error 2</pre>
