From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forte: init at 1.1.0
Date: Wed, 02 Sep 2026 17:46:41 +0000
Message-ID: <559180.c5513877841@nixpkgs.nixlore.dev>
In-Reply-To: <559180@nixpkgs.nixlore.dev>
References: <559180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559180#issuecomment-5513877841
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So actually (and it was already the same in the first run) nixpkgs-review completes the build phase successfully:

```
forte> buildPhase completed in 1 minutes 58 seconds
  forte> Running phase: checkPhase
  forte> # github.com/willfish/forte.test
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000023.o) was built for newer 
```

The failure occurs at the checkPhase, but this time it's different:

```
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2288175896/000036.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2288175896/000037.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2288175896/000038.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: dylib (/nix/store/byn0bp1h0mmnc53zqjhda2h9gli4y4ab-libresolv-96/lib/libresolv.dylib) was built for newer macOS version (14.0) than being linked (11.0)
  forte> buildPhase completed in 1 minutes 58 seconds
  forte> Running phase: checkPhase
  forte> # github.com/willfish/forte.test
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000023.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000024.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000025.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000026.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000027.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000028.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000029.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000030.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000031.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000032.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000033.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000034.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000035.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000036.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000037.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000039.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: object file (/nix/build/nix-5199-1842267918/go-link-2744118917/000038.o) was built for newer macOS version (14.0) than being linked (11.0)
  forte> ld: warning: dylib (/nix/store/byn0bp1h0mmnc53zqjhda2h9gli4y4ab-libresolv-96/lib/libresolv.dylib) was built for newer macOS version (14.0) than being linked (11.0)
  forte> --- FAIL: TestGetRadioStationByUUID (0.00s)
  forte>     --- FAIL: TestGetRadioStationByUUID/radiobrowser (0.00s)
  forte> panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered, repanicked]
  forte> 
  forte> goroutine 6 [running]:
  forte> testing.tRunner.func1.2({0x1031a8b60, 0x7a3cc3e1c230})
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:1974 +0x1a0
  forte> testing.tRunner.func1()
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:1977 +0x318
  forte> panic({0x1031a8b60?, 0x7a3cc3e1c230?})
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/runtime/panic.go:860 +0x12c
  forte> net/http/httptest.newLocalListener()
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:72 +0xd4
  forte> net/http/httptest.NewUnstartedServer(...)
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:120
  forte> net/http/httptest.NewServer({0x10329e040, 0x7a3cc3e28168})
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:107 +0x28
  forte> github.com/willfish/forte.radioBrowserServerForStation(0x7a3cc3f96008, {{0x7a3cc3e14670, 0xf}, {0x7a3cc3e24138, 0x12}, {0x7a3cc3e3e1b0, 0x21}, {0x7a3cc3e3e000, 0x27}, {0x7a3cc3e3e210, ...}, ...})
  forte>  /nix/build/nix-5199-1842267918/source/libraryservice_radio_test.go:105 +0xe4
  forte> github.com/willfish/forte.TestGetRadioStationByUUID.func2(_, {{{0x7a3cc3e14670, 0xf}, {0x7a3cc3e24138, 0x12}, {0x7a3cc3e3e000, 0x27}, {0x7a3cc3e3e1b0, 0x21}, {0x7a3cc3e3e210, ...}, ...}, ...})
  forte>  /nix/build/nix-5199-1842267918/source/libraryservice_radio_test.go:135 +0x114
  forte> github.com/willfish/forte.TestGetRadioStationByUUID.func31(0x7a3cc3f96008)
  forte>  /nix/build/nix-5199-1842267918/source/libraryservice_radio_test.go:254 +0x7c
  forte> testing.tRunner(0x7a3cc3f96008, 0x7a3cc3e2c120)
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:2036 +0xc4
  forte> created by testing.(*T).Run in goroutine 22
  forte>  /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:2101 +0x3a8
  forte> FAIL     github.com/willfish/forte       0.489s
  forte> FAIL
  error: Cannot build '/nix/store/zskq5nr0dc5hbsn3llzxzxrisqvw8pad-forte-1.1.0.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/m2z3sdl5mm0sqp7sbwsj7smpqnjzrzmx-forte-1.1.0
         Last 25 log lines:
         > goroutine 6 [running]:
         > testing.tRunner.func1.2({0x1031a8b60, 0x7a3cc3e1c230})
         >    /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:1974 +0x1a0
         > testing.tRunner.func1()
         >       /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:1977 +0x318
         > panic({0x1031a8b60?, 0x7a3cc3e1c230?})
         >        /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/runtime/panic.go:860 +0x12c
         > net/http/httptest.newLocalListener()
         >     /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:72 +0xd4
         > net/http/httptest.NewUnstartedServer(...)
         >       /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:120
         > net/http/httptest.NewServer({0x10329e040, 0x7a3cc3e28168})
         >   /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/net/http/httptest/server.go:107 +0x28
         > github.com/willfish/forte.radioBrowserServerForStation(0x7a3cc3f96008, {{0x7a3cc3e14670, 0xf}, {0x7a3cc3e24138, 0x12}, {0x7a3cc3e3e1b0, 0x21}, {0x7a3cc3e3e000, 0x27}, {0x7a3cc3e3e210, ...}, ...})
         >    /nix/build/nix-5199-1842267918/source/libraryservice_radio_test.go:105 +0xe4
         > github.com/willfish/forte.TestGetRadioStationByUUID.func2(_, {{{0x7a3cc3e14670, 0xf}, {0x7a3cc3e24138, 0x12}, {0x7a3cc3e3e000, 0x27}, {0x7a3cc3e3e1b0, 0x21}, {0x7a3cc3e3e210, ...}, ...}, ...})
         >   /nix/build/nix-5199-1842267918/source/libraryservice_radio_test.go:135 +0x114
         > github.com/willfish/forte.TestGetRadioStationByUUID.func31(0x7a3cc3f96008)
         >        /nix/build/nix-5199-1842267918/source/libraryservice_radio_test.go:254 +0x7c
         > testing.tRunner(0x7a3cc3f96008, 0x7a3cc3e2c120)
         >    /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:2036 +0xc4
         > created by testing.(*T).Run in goroutine 22
         >    /nix/store/jdgrfinlrf89z3wdfa6ipr1chpny5v11-go-1.26.7/share/go/src/testing/testing.go:2101 +0x3a8
         > FAIL  github.com/willfish/forte       0.489s
         > FAIL
         For full logs, run:
           nix log /nix/store/zskq5nr0dc5hbsn3llzxzxrisqvw8pad-forte-1.1.0.drv
  error: Cannot build '/nix/store/r529rw748f3s15j7n83l8xnriqrjld5w-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/qf2nv4qb62kp9wf5lcbg3a2hb38i2wam-review-shell
  1 package failed to build:
  forte
  got build log for '/nix/store/zskq5nr0dc5hbsn3llzxzxrisqvw8pad-forte-1.1.0.drv^*' from 'daemon
```

And once again, this shows up in the automatic comment, but nixpkgs-review itself seems to ignore it:

![Screenshot_20260902-194444.png](https://github.com/user-attachments/assets/4a11ec2a-6596-46f5-b152-c1d70c6e3e85)

I'm not an Apple user so I cannot judge if this is a real problem or not, unfortunately.
