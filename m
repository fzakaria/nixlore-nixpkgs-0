From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 13:36:51 +0000
Message-ID: <456702.c3461569352@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#issuecomment-3461569352
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish I knew why its suddenly working with the removed things, it refused to work without them previously. I'm gonna sleep cause I think im losing my mind continuing to stare at this tonight

It's due to either - you didn't have the `wrapGAppsHook3` in `nativeBuildInputs` or you didn't have those respective packages in `buildInputs`. You can refer to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gnome.section.md for more info.

Either way I am still getting the read-only error...
```
$ RUST_BACKTRACE=full result/bin/deadlock-modmanager

thread 'main' panicked at /build/deadlock-modmanager-0.9.2-vendor/tauri-2.8.5/src/app.rs:1301:11:
Failed to setup app: error encountered during setup hook: Read-only file system (os error 30)
stack backtrace:
   0:     0x56239486adb5 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::hf1e71c28b59325ee
   1:     0x56239488a7bf - core::fmt::write::hc4febdda74c454cb
   2:     0x56239484b93f - std::io::Write::write_fmt::h14e155ff7c4fec67
   3:     0x56239486ac53 - std::sys::backtrace::BacktraceLock::print::h3dc3fda8e6e4b039
   4:     0x562394844c2e - std::panicking::default_hook::{{closure}}::hbee427eb2f3c4954
   5:     0x562394844af5 - std::panicking::default_hook::h2184c47b4843a9d3
   6:     0x56239484515e - std::panicking::rust_panic_with_hook::h58f026efd20e8c46
   7:     0x56239486b7ca - std::panicking::begin_panic_handler::{{closure}}::h3155368b6f60e02e
   8:     0x56239486afa9 - std::sys::backtrace::__rust_end_short_backtrace::h94059a4f7b238955
   9:     0x562394844ccd - __rustc[8ed47d4163cac052]::rust_begin_unwind
  10:     0x562393a6eb50 - core::panicking::panic_fmt::hcbc93d36a8855a76
  11:     0x562393d8ad1b - tauri::app::App<R>::make_run_event_loop_callback::{{closure}}::hdbf6636e3e74fb2d
  12:     0x562393ac9faf - tauri_runtime_wry::handle_event_loop::he729b0ac8e45ab25
  13:     0x562393d66b5b - tauri_runtime_wry::make_event_handler::{{closure}}::h36eefe2f609bad6f
  14:     0x562393d79e75 - tao::platform_impl::platform::event_loop::EventLoop<T>::run_return::hfbe6358c03fcc983
  15:     0x562393adc80f - tao::platform_impl::platform::event_loop::EventLoop<T>::run::h585942b2a73f4a0b
  16:     0x562393b05a11 - tauri::app::Builder<R>::run::he6721f01a790b1f8
  17:     0x562393abf289 - desktop_lib::run::haa01e42952a5aa0c
  18:     0x562393a706c6 - std::sys::backtrace::__rust_begin_short_backtrace::hf0233a927a182d8f
  19:     0x562393a706bc - std::rt::lang_start::{{closure}}::hf50b8291db79519c
  20:     0x562394842b35 - std::rt::lang_start_internal::h31ff5e63264bf70f
  21:     0x562393a7071d - main
  22:     0x7f8ffe42a4d8 - __libc_start_call_main
  23:     0x7f8ffe42a59b - __libc_start_main_alias_1
  24:     0x562393a705e5 - _start
  25:                0x0 - <unknown>
```
