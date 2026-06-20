From: "fukege" <fukege@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add libXcursor and libXi to buildInputs
Date: Sat, 20 Jun 2026 15:01:57 +0000
Message-ID: <533513.c4758636064@nixpkgs.nixlore.dev>
In-Reply-To: <533513@nixpkgs.nixlore.dev>
References: <533513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533513#issuecomment-4758636064
X-GitHub-Login: fukege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the push to investigate further. You were absolutely right.
At first,i updated my system then encountered the issue:
```
thread 'main' (11249) panicked at src/main.rs:186:6:
called `Result::unwrap()` on an `Err` value: EventLoopCreation(Os(OsError { line: 788, file: "/build/niri-26.04-vendor/source-registry-0/winit-0.30.13/src/platform_impl/linux/mod.rs", error: XNotSupported(LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libXcursor.so.1: cannot open shared object file: No such file or directory); opening library failed (libXcursor.so: cannot open shared object file: No such file or directory)" })) }))
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: niri::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
details:
```
thread 'main' (11369) panicked at src/main.rs:186:6:
called `Result::unwrap()` on an `Err` value: EventLoopCreation(Os(OsError { line: 788, file: "/build/niri-26.04-vendor/source-registry-0/winit-0.30.13/src/platform_impl/linux/mod.rs", error: XNotSupported(LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libXcursor.so.1: cannot open shared object file: No such file or directory); opening library failed (libXcursor.so: cannot open shared object file: No such file or directory)" })) }))
stack backtrace:
   0:     0x5ccbba6877ba - <<std[e114a732dcca3553]::sys::backtrace::BacktraceLock>::print::DisplayBacktrace as core[3450ada48eaa0180]::fmt::Display>::fmt
   1:     0x5ccbb9a2659a - core[3450ada48eaa0180]::fmt::write
   2:     0x5ccbba68a036 - std[e114a732dcca3553]::io::default_write_fmt::<std[e114a732dcca3553]::sys::stdio::unix::Stderr>
   3:     0x5ccbba68339c - std[e114a732dcca3553]::panicking::default_hook::{closure#0}
   4:     0x5ccbba685810 - std[e114a732dcca3553]::panicking::default_hook
   5:     0x5ccbba6859db - std[e114a732dcca3553]::panicking::panic_with_hook
   6:     0x5ccbba683448 - std[e114a732dcca3553]::panicking::panic_handler::{closure#0}
   7:     0x5ccbba682bc9 - std[e114a732dcca3553]::sys::backtrace::__rust_end_short_backtrace::<std[e114a732dcca3553]::panicking::panic_handler::{closure#0}, !>
   8:     0x5ccbba6837fd - __rustc[d8ff9d08a1174409]::rust_begin_unwind
   9:     0x5ccbb97a007c - core[3450ada48eaa0180]::panicking::panic_fmt
  10:     0x5ccbb979fd52 - core[3450ada48eaa0180]::result::unwrap_failed
  11:     0x5ccbba2282d3 - niri::main::h8019093b796e8d4d
  12:     0x5ccbba24d053 - std::sys::backtrace::__rust_begin_short_backtrace::h827a6294a0146eb5
  13:     0x5ccbba23f979 - std::rt::lang_start::{{closure}}::h54eefb8db22dee39
  14:     0x5ccbba6854d7 - std[e114a732dcca3553]::rt::lang_start_internal
  15:     0x5ccbba22943c - main
  16:     0x7df32162b285 - __libc_start_call_main
  17:     0x7df32162b338 - __libc_start_main_alias_2
  18:     0x5ccbb980c8e5 - _start
  19:                0x0 - <unknown>
```
i did a clean revert of my patch and performed a cross-test with different display managers:
- with SDDM `niri` (without any patches) startup normally
- with GDM the `niri` crashes on startup with the `libXcursor.so` panic(which led me to believe it was a `niri` packaging issue).There are still many error that startup with GDM.

In addition: this patch alone cannot solve the problem of GDM,that's why i changed to SDDM.
