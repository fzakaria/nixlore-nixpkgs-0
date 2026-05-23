From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.51.2 -> 3.53.1
Date: Sat, 23 May 2026 10:17:48 +0000
Message-ID: <519724.c4525039344@nixpkgs.nixlore.dev>
In-Reply-To: <519724@nixpkgs.nixlore.dev>
References: <519724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519724#issuecomment-4525039344
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that `tinysparql` fails tests in `staging` now.

Confirmed as:

```
$ nix build github:NixOS/nixpkgs/staging#tinysparql -L
...
tinysparql> 22/47 core+slow - tinysparql:sparql                              FAIL            0.23s   killed by signal 6 SIGABRT
tinysparql> >>> TINYSPARQL_DEBUG=fts-integrity MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LANG=en_US.UTF8 LANGUAGE=en_US:C:POSIX MESON_TEST_ITERATION=1 MALLOC_PERTURB_=124 LD_LIBRARY_PATH=/build/tinysparql-3.11.1/build/src/libtinysparql ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/tinysparql-3.11.1/build/tests/core/tracker-sparql-test
tinysparql>  ✀
tinysparql> TAP version 14
tinysparql> # random seed: R02S8d59db1499fba64f79ebf6d8619c5bad
tinysparql> 1..491
tinysparql> # Start of core tests
tinysparql> # Start of sparql tests
tinysparql> # Start of aggregates tests
tinysparql> # GLib-GIO-DEBUG: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
tinysparql> # Tracker-DEBUG: Saving DB locale as: 'C'
tinysparql> not ok /core/sparql/aggregates/aggregate-1 - Tracker-FATAL-ERROR: --- /build/tinysparql-3.11.1/tests/core/aggregates/aggregate-1.out        2026-04-14 21:01:56.000000000 +0000 +++ -       2026-05-23 10:16:13.181191105 +0000 @@ -1 +1 @@ -"9"    "3.33333333333333"      "5"     "1" +"9"        "3.3333333333333335"    "5"     "1"
tinysparql> Bail out!
```
