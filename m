From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ayatana-indicator-datetime fails under heavy load
Date: Thu, 10 Sep 2026 18:43:25 +0000
Message-ID: <561741.c5623720171@nixpkgs.nixlore.dev>
In-Reply-To: <561741@nixpkgs.nixlore.dev>
References: <561741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561741#issuecomment-5623720171
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have the full build log?

I built it again with a empty store and was able to get a different failure this time

```
Test project /build/source/build
      Start  1: test-datetime
 1/30 Test  #1: test-datetime ..........................................   Passed    0.27 sec
      Start  2: test-sound
 2/30 Test  #2: test-sound .............................................   Passed    8.94 sec
      Start  3: test-notification-response
 3/30 Test  #3: test-notification-response .............................   Passed    3.15 sec
      Start  4: test-actions
 4/30 Test  #4: test-actions ...........................................   Passed    1.17 sec
      Start  5: test-alarm-queue
 5/30 Test  #5: test-alarm-queue .......................................   Passed    0.37 sec
      Start  6: dear-reader-the-next-test-takes-60-seconds
 6/30 Test  #6: dear-reader-the-next-test-takes-60-seconds .............   Passed    0.07 sec
      Start  7: test-clock
 7/30 Test  #7: test-clock .............................................   Passed   61.99 sec
      Start  8: test-exporter
 8/30 Test  #8: test-exporter ..........................................***Timeout 1500.10 sec
Running main() from gmock_main.cc
[==========] Running 3 tests from 1 test suite.
[----------] Global test environment set-up.
[----------] 3 tests from ExporterFixture
[ RUN      ] ExporterFixture.HelloWorld
[       OK ] ExporterFixture.HelloWorld (70 ms)
[ RUN      ] ExporterFixture.Publish

(process:5512): ayatana-indicator-datetime-ERROR **: 17:23:27.828: /build/source/tests/glib-fixture.h:78: timed out waiting for signal '\x80\xb8H'

      Start  9: test-formatter
 9/30 Test  #9: test-formatter .........................................   Passed    0.15 sec
      Start 10: test-live-actions
10/30 Test #10: test-live-actions ......................................   Passed    3.60 sec
      Start 11: test-locations
11/30 Test #11: test-locations .........................................   Passed    0.14 sec
      Start 12: test-menu-appointments
12/30 Test #12: test-menu-appointments .................................   Passed    0.03 sec
      Start 13: test-menus
13/30 Test #13: test-menus .............................................   Passed    2.48 sec
      Start 14: test-planner
14/30 Test #14: test-planner ...........................................   Passed    0.10 sec
      Start 15: test-settings
15/30 Test #15: test-settings ..........................................   Passed    0.15 sec
      Start 16: test-timezone-timedated
16/30 Test #16: test-timezone-timedated ................................   Passed    1.18 sec
      Start 17: test-utils
17/30 Test #17: test-utils .............................................   Passed    0.07 sec
      Start 18: test-eds-ics-all-day-events
18/30 Test #18: test-eds-ics-all-day-events ............................   Passed    7.05 sec
      Start 19: test-eds-ics-repeating-events
19/30 Test #19: test-eds-ics-repeating-events ..........................   Passed    8.36 sec
      Start 20: test-eds-ics-nonrepeating-events
20/30 Test #20: test-eds-ics-nonrepeating-events .......................   Passed    7.86 sec
      Start 21: test-eds-ics-repeating-valarms
21/30 Test #21: test-eds-ics-repeating-valarms .........................   Passed    8.46 sec
      Start 22: test-eds-ics-missing-trigger
22/30 Test #22: test-eds-ics-missing-trigger ...........................   Passed    7.98 sec
      Start 23: test-eds-ics-tzids
23/30 Test #23: test-eds-ics-tzids .....................................   Passed    7.92 sec
      Start 24: test-eds-ics-tzids-2
24/30 Test #24: test-eds-ics-tzids-2 ...................................   Passed    7.53 sec
      Start 25: test-eds-ics-tzids-utc
25/30 Test #25: test-eds-ics-tzids-utc .................................   Passed    7.62 sec
      Start 26: test-eds-ics-non-attending-alarms
26/30 Test #26: test-eds-ics-non-attending-alarms ......................   Passed    8.02 sec
      Start 27: test-eds-ics-repeating-events-with-individual-change
27/30 Test #27: test-eds-ics-repeating-events-with-individual-change ...   Passed    7.59 sec
      Start 28: test-eds-ics-alarm-custom-sound
28/30 Test #28: test-eds-ics-alarm-custom-sound ........................   Passed    7.51 sec
      Start 29: test-timezone-geoclue
29/30 Test #29: test-timezone-geoclue ..................................   Passed    1.10 sec
      Start 30: test-timezones
30/30 Test #30: test-timezones .........................................   Passed    0.84 sec

97% tests passed[0;0m, [0;31m1 tests failed[0;0m out of 30

Total Test time (real) = 1671.87 sec

The following tests FAILED:
	[0;31m  8 - test-exporter (Timeout)[0;0m
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```

Will try to get the original error
