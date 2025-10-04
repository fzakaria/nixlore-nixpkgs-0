From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moxnotify: init at 0.1.0
Date: Sat, 04 Oct 2025 15:46:41 +0000
Message-ID: <448405.c3368368253@nixpkgs.nixlore.dev>
In-Reply-To: <448405@nixpkgs.nixlore.dev>
References: <448405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448405#issuecomment-3368368253
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a wayland-exclusively I got:
```
RUST_BACKTRACE=full moxnotify

thread 'main' panicked at daemon/src/rendering/wgpu_state.rs:25:14:
Failed to find suitable adapter: NotFound { active_backends: Backends(0x0), requested_backends: Backends(NOOP | VULKAN | GL | METAL | DX12 | BROWSER_WEBGPU), supported_backends: Backends(VULKAN | GL), no_fallback_backends: Backends(0x0), no_adapter_backends: Backends(0x0), incompatible_surface_backends: Backends(0x0) }
stack backtrace:
   0:     0x5560d6e6551c - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hc63c6f7d7797262d
   1:     0x5560d6b52a93 - core::fmt::write::h04a05d67612ec711
   2:     0x5560d6e483eb - std::io::Write::write_fmt::h4be62c3b8e193e71
   3:     0x5560d6e44b29 - std::panicking::rust_panic_with_hook::h346ebaa42917f592
   4:     0x5560d6e65a98 - std::panicking::begin_panic_handler::{{closure}}::h0b05e73d9c1fac68
   5:     0x5560d6e659f9 - std::sys::backtrace::__rust_end_short_backtrace::hc30d33c93b2d1f3b
   6:     0x5560d6e441bc - __rustc[8ed47d4163cac052]::rust_begin_unwind
   7:     0x5560d685098f - core::panicking::panic_fmt::h00861d2bf36d4e75
   8:     0x5560d68507f5 - core::result::unwrap_failed::h2e6b08495249f299
   9:     0x5560d6ab742b - daemon::Moxnotify::new::{{closure}}::h4e562e01d634af5f
  10:     0x5560d6afc831 - daemon::main::{{closure}}::h386a7acce353a9b0
  11:     0x5560d6af9f8d - daemon::main::ha91dfba45872070e
  12:     0x5560d69609e6 - std::sys::backtrace::__rust_begin_short_backtrace::h507dfbbdd0369993
Aborted                    (core dumped)RUST_BACKTRACE=full moxnotify
```I dont seem to have WLR_RENDERER set.
