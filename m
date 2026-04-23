From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Staging 25.11] systemd: 258.5 -> 258.7
Date: Thu, 23 Apr 2026 16:06:59 +0000
Message-ID: <509390.r4164030704@nixpkgs.nixlore.dev>
In-Reply-To: <509390@nixpkgs.nixlore.dev>
References: <509390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509390#pullrequestreview-4164030704
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tried `nix-build -A nixosTests.systemd-initrd-luks-tpm2` and it failed with:

```
error: builder for '/nix/store/prbv30z32nv0gs3jjf7dpfj08py7hkzm-libgudev-238.drv' failed with exit code 1;
       last 25 log lines:
       > >>> LD_LIBRARY_PATH=/build/libgudev-238/build/gudev MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=254 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 /build/libgudev-238/build/tests/test-gudevdevice
       >  ✀
       > stdout:
       > TAP version 14
       > # random seed: R02S8ef8522e1434b3e4d1ecdfc6e34bf166
       > 1..1
       > # Start of gudev tests
       > # MESSAGE: error is: 22, Invalid argument
       > # MESSAGE: tags list entry form udev device (nil): (nil)
       > not ok /gudev/tags - ERROR:../tests/test-gudevdevice.c:44:test_tags: assertion failed (expected_tags == g_udev_device_get_tags (dev)): length 3 does not equal length 0
       > Bail out!
       > stderr:
       > **
       > ERROR:../tests/test-gudevdevice.c:44:test_tags: assertion failed (expected_tags == g_udev_device_get_tags (dev)): length 3 does not equal length 0
       >
       >
       >
       > Summary of Failures:
       >
       > 4/4 test-gudevdevice       FAIL            0.11s   killed by signal 6 SIGABRT
       >
       > Ok:                3
       > Fail:              1
       >
       > Full log written to /build/libgudev-238/build/meson-logs/testlog.txt
       For full logs, run:
               nix log /nix/store/prbv30z32nv0gs3jjf7dpfj08py7hkzm-libgudev-238.drv
```
