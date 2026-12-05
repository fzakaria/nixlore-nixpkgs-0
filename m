From: "minrv4" <minrv4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: crashes with SIGILL on CPUs without AVX-512 (built with -march=native)
Date: Sat, 05 Dec 2026 06:36:40 +0000
Message-ID: <592645.c7433479425@nixpkgs.nixlore.dev>
In-Reply-To: <592645@nixpkgs.nixlore.dev>
References: <592645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592645#issuecomment-7433479425
X-GitHub-Login: minrv4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Adding another data point for `ladybird-0-unstable-2026-11-01` from `cache.nixos.org`: this also affects **Intel CPUs that DO support AVX-512**, because an AMD Hydra builder + unstripped `-Ctarget-cpu=native` in `rustc` emits **AMD-exclusive `SSE4a` (`insertq`)** instructions.

> asm
> => 0x76763726f24a <_RNvMs1_NtNtNtNtCsh8laf9gelU0_11libweb_rust3css5style11publication5driveNtB9_13RetainedState17engine_full_drive+9386>:
>     insertq $0x8,$0x8,%xmm0,%xmm0

- **System:** MSI GF63 — Intel Core i7-11800H (Tiger Lake-H, supports `x86-64-v4` / AVX-512, no `sse4a`), 16 GB RAM, RTX 3050, NixOS (CachyOS kernel `x86-64-v4`)
- **Store path:** `/nix/store/5ws5k66jp35x76hz3xgannap4zyw4s0j-ladybird-0-unstable-2026-11-01`
- **Fault:** `.WebContent-wrapped` receives `SIGILL` (`Signal: 4`) inside `libweb_rust::css::style::publication::drive::RetainedState::engine_full_drive` (`liblagom-web.so.0 + 0x406f24a`):

### Steps to reproduce
1. On an Intel x86_64 machine (tested on MSI GF63 with Intel Core i7-11800H, which supports AVX2/AVX-512 but has no `sse4a` flag), install `ladybird` (`0-unstable-2026-11-01`) from `cache.nixos.org`.
2. Launch `Ladybird` and load a page until HTML parsing triggers style/layout update in `WebContent`.
3. Observe `.WebContent-wrapped` crashing with `Signal: 4 (ILL)` (`coredumpctl`).

#### Backtrace (`coredumpctl debug 220432`)
```text
Program terminated with signal SIGILL, Illegal instruction.
#0  0x000076762f9295ed in syscall () from .../libc.so.6
#1  0x00007676315ba3a6 in Core::CrashHandler::handle_fatal_signal(int, siginfo_t*, void*) () from .../liblagom-core.so.0
#2  <signal handler called>
#3  0x000076763726f24a in <libweb_rust::css::style::RetainedState>::engine_full_drive () from .../liblagom-web.so.0
#4  0x000076763725c3be in _RNvMs0_NtNtNtCsh8laf9gelU0_11libweb_rust3css5style11publicationNtB7_13RetainedState36engine_computed_element_record_delta ()
...
#24 0x0000767634964cbe in Web::HTML::HTMLParserEndState::check_progress() ()
