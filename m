From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.15.1 -> 1.15.2
Date: Sat, 25 Apr 2026 09:49:33 +0000
Message-ID: <513282.c4318675030@nixpkgs.nixlore.dev>
In-Reply-To: <513282@nixpkgs.nixlore.dev>
References: <513282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513282#issuecomment-4318675030
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513282`
Commit: [`d49297937793263f392c1ac693d5b778d0e91300`](https://github.com/NixOS/nixpkgs/commit/d49297937793263f392c1ac693d5b778d0e91300) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d49297937793263f392c1ac693d5b778d0e91300..pull/513282/head))
Merge: [`78ad20c9c6c2340b1525f60603741fd13a4716a5`](https://github.com/NixOS/nixpkgs/commit/78ad20c9c6c2340b1525f60603741fd13a4716a5)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24925786930

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ioq3-scion
- quake3arena
- quake3arena-hires

  :white_check_mark: 15 packages built:

- collabora-online
- craftos-pc
- ioquake3
- mumble
- mumble_overlay
- murmur
- poco
- poco.dev
- pothos
- projectm-sdl-cpp
- quake3demo
- quake3demo-hires
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc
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

  :x: 17 packages failed to build:

- collabora-online
- craftos-pc
- ioq3-scion
- ioquake3
- mumble
- murmur
- poco
- poco.dev
- pothos
- projectm-sdl-cpp
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc
- wahay

---

Error logs: `aarch64-linux`

poco
<pre>
!!!FAILURES!!!
Runs: 100   Failures: 1   Errors: 0

There was 1 failure:
 1: CppUnit::TestCaller&lt;SQLiteTest&gt;.testSQLChannel
    &quot;4 == rs1.rowCount()&quot;
    in &quot;/build/source/Data/SQLite/testsuite/src/SQLiteTest.cpp&quot;, line 2862

12/12 Test  #1: Foundation .......................   Passed  192.04 sec

92% tests passed, 1 tests failed out of 12

Total Test time (real) = 192.05 sec

The following tests FAILED:
	 10 - DataSQLite (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- ioq3-scion
- quake3arena
- quake3arena-hires

  :white_check_mark: 8 packages built:

- craftos-pc
- ioquake3
- mumble
- poco
- poco.dev
- quake3demo
- quake3demo-hires
- vscode-extensions.jackmacwindows.craftos-pc

---

Error logs: `x86_64-darwin`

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
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:2447: build/release-darwin-x86_64/ioquake3.x86_64] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-4557-1800045034/source&#x27;
make[1]: *** [Makefile:1639: targets] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-4557-1800045034/source&#x27;
make: *** [Makefile:1550: release] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 11 packages failed to build:

- craftos-pc
- ioq3-scion
- ioquake3
- mumble
- poco
- poco.dev
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires
- vscode-extensions.jackmacwindows.craftos-pc

---

Error logs: `aarch64-darwin`

poco
<pre>AsyncNotificationCenterTest::testCleanupDestruction:
AsyncNotificationCenterTest::testEdgeCases:
NotificationQueueTest::testQueueDequeue:
NotificationQueueTest::testQueueDequeueUrgent:
NotificationQueueTest::testWaitDequeue:
NotificationQueueTest::testThreads:
NotificationQueueTest::testDefaultQueue:
NotificationQueueTest::testWakeUpAllBeforeWait:
PriorityNotificationQueueTest::testQueueDequeue:
PriorityNotificationQueueTest::testWaitDequeue:

92% tests passed, 1 tests failed out of 12

Total Test time (real) = 1500.08 sec

The following tests FAILED:
	  1 - Foundation (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
