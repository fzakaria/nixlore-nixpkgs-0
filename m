From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Sun, 28 Dec 2025 20:39:16 +0000
Message-ID: <428206.c3695031953@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#issuecomment-3695031953
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not run for me:
```
[nix-shell:~/.cache/nixpkgs-review/pr-428206]$ ./results/graphite-x86_64-linux/bin/graphite

Available WGPU adapters:
[0] Vulkan IntegratedGpu (Name: Intel(R) Iris(R) Xe Graphics (ADL GT2), Driver: Intel open-source Mesa driver, Device: 18086)
[1] Vulkan Cpu (Name: llvmpipe (LLVM 21.1.2, 256 bits), Driver: llvmpipe, Device: 0)
[2] Gl IntegratedGpu (Name: Mesa Intel(R) Iris(R) Xe Graphics (ADL GT2), Driver: , Device: 0)

Using WGPU adapter: AdapterInfo { name: "Intel(R) Iris(R) Xe Graphics (ADL GT2)", vendor: 32902, device: 18086, device_type: IntegratedGpu, driver: "Intel open-source Mesa driver", driver_info: "Mesa 25.3.2", backend: Vulkan }

thread 'main' (2271610) panicked at /build/graphite-binary-0-unstable-2025-12-15-vendor/xkbcommon-dl-0.4.2/src/x11.rs:59:28:
Library libxkbcommon-x11.so could not be loaded.
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::option::expect_failed
   3: xkbcommon_dl::x11::xkbcommon_x11_handle
   4: std::sync::poison::once::Once::call_once_force::{{closure}}
   5: std::sys::sync::once::futex::Once::call
   6: winit_common::xkb::Context::from_x11_xkb
   7: winit_x11::event_loop::EventLoop::new
   8: winit::platform_impl::linux::EventLoop::new
   9: graphite_desktop::start
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
