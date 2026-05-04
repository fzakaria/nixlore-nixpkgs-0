From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsduck: 3.40-4165 -> 3.44-4676; build fixes
Date: Mon, 04 May 2026 19:53:33 +0000
Message-ID: <454832.c4374041128@nixpkgs.nixlore.dev>
In-Reply-To: <454832@nixpkgs.nixlore.dev>
References: <454832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454832#issuecomment-4374041128
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MessageQueueTest



> > The tests are failing:
> > ```
> > buildPhase completed in 7 minutes 21 seconds
> > Running phase: checkPhase
> > check flags: -j24 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash NODEKTEC=1 NOGITHUB=1 NOHIDES=1 NOPCSC=1 NOVATEK=1 SYSPREFIX=/ SYSROOT=/nix/store/sfd2ffwiz02c486mbb5v0cv2m5h0y1ha-tsduck-3.43-4549 VERBOSE=y test
> > \
> > TSPLUGINS_PATH=/build/source/bin/release-x86_64-localhost LD_LIBRARY_PATH=/build/source/bin/release-x86_64-localhost \
> > TS_CURL_RETRY="RETRY=5,INTERVAL=100,HOST=tsduck.io" \
> > /build/source/bin/release-x86_64-localhost/utest 
> > *** MemoryPluginTest::All, incorrect value, utestMemoryPlugin.cpp, line 209
> > expected: 3 ("REF_PACKETS_COUNT")
> > actual:   0 ("output_packets.size()")
> > *** MessageQueueTest::Queue, assertion failure, utestMessageQueue.cpp, line 145
> > condition: thread.start()
> > *** ThreadTest::DeleteWhenTerminated, assertion failure, utestThread.cpp, line 190
> > condition: thread->start()
> > *** ThreadTest::MutexTimeout, assertion failure, utestThread.cpp, line 258
> > condition: thread.start()
> > *** ThreadTest::Termination, assertion failure, utestThread.cpp, line 141
> > condition: thread.start()
> > *** TSProcessorTest::Processing, incorrect value, utestTSProcessor.cpp, line 230
> > expected: 5 ("5")
> > actual:   1 ("handler1.logs.size()")
> > *** FAILURES (6 tests FAILED, 682 passed, 6 assertions FAILED, 32561 passed)
> > make[2]: *** [Makefile:45: test-shared] Error 1
> > make[1]: *** [Makefile:42: test] Error 2
> > make: *** [Makefile:29: test] Error 2
> > error: Cannot build '/nix/store/hh3i55xk8fqm2pl03nmv7n6jfswradj8-tsduck-3.43-4549.drv'.
> > ```
> 
> I'm baffled. It builds on every major system, I just posted my results above.
> 
> TBH I don't know what `condition: thread.start()` means as a test failure, precisely ... @SuperSandro2000 could it be your build ran into cgroups / ulimit or OOM somehow?

I think after the first failure the test framework shuts down and does not allow creating new threads. The tests do an asset on thread.start() and fail.

https://github.com/tsduck/tsduck/blob/de67425c97a9735195da7b78b895e4985af085f2/src/utest/utestTSUnitThread.h
