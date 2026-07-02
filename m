From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Thu, 02 Jul 2026 08:17:10 +0000
Message-ID: <521260.c4863647696@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4863647696
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.implicit` fails in the test-suite with:

```
test-implicit: internal error: evacuate: strange closure type 0
Stack trace:
                  0xa195d0    set_initial_registers (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
            0x7ffff7d805a8    dwfl_thread_getframes (/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib/libdw-0.194.so)
            0x7ffff7d8000a    get_one_thread_cb (/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib/libdw-0.194.so)
            0x7ffff7d803cc    dwfl_getthreads (/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib/libdw-0.194.so)
            0x7ffff7d808aa    dwfl_getthread_frames (/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib/libdw-0.194.so)
                  0xa19d51    libdwGetBacktrace (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa1eb26    rtsFatalInternalErrorFn (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa1ed6c    barf (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0x40bdbe    evacuate1 (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0x409e52    scavenge_block1 (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa3d598    scavenge_loop1 (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa32725    scavenge_until_all_done (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa341a0    GarbageCollect (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa224f7    scheduleDoGC (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa230d2    schedule (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa23b6c    scheduleWorker (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
                  0xa276e9    workerStart (/build/implicit-0.4.1.0/dist/build/test-implicit/test-implicit)
            0x7ffff7a9dd53    start_thread (/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6)
            0x7ffff7b2563c    __clone3 (/nix/store/8kvxvr3pmsypxiypq4g8zy13glnfr7nx-glibc-2.42-67/lib/libc.so.6)

    (GHC version 9.12.4.20260614 for x86_64_unknown_linux)
    Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
```

Did not look into it further, but we should check whether that's indeed a GHC bug and already known for rc2?
