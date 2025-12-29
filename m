From: "ProfessorHoover" <ProfessorHoover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Czkawka: Included program Krokiet fails to start.
Date: Mon, 29 Dec 2025 05:00:28 +0000
Message-ID: <474963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474963
X-GitHub-Login: ProfessorHoover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Krokiet is an included program in the package Czkawka. When launched from a terminal, it outputs an error that the backend was not configured. I believe this is either due to a missing build flag for the backend to use as indicated [here](https://github.com/qarmin/czkawka/blob/master/krokiet/README.md), or maybe a missing dependency although I have been unable to determine which one. 

### Steps to reproduce

Run Krokiet from the terminal

### Expected behaviour

Krokiet should open as an alternative frontend for the czkawaka duplicate scanner

### Screenshots

_No response_

### Relevant log output

```console
14:54:49.075 [INFO] czkawka_core::common::logger: Logging to file "/home/professor/.cache/czkawka/krokiet.log" and terminal
14:54:49.081 [INFO] czkawka_core::common::logger: Krokiet version: 10.0.0, release mode, rust 1.91.1 (2025-11-07), os NixOS 25.11.0 (x86_64 64-bit), 16 cpu/threads, features(0): [], app cpu version: x86-64-v1 (SSE2), os cpu version: x86-64-v3 (AVX2)
14:54:49.081 [INFO] czkawka_core::common::config_cache_path: Config folder set to "/home/professor/.config/krokiet" and cache folder set to "/home/professor/.cache/czkawka"
14:54:49.081 [INFO] krokiet: Krokiet features(2): [winit_femtovg, winit_software]
14:54:49.096 [ERROR] log_panics: thread 'main' panicked at 'Failed to create main window: Could not initialize backend.
Error from Winit backend: Error initializing winit event loop: os error at /build/czkawka-10.0.0-vendor/winit-0.30.12/src/platform_impl/linux/wayland/event_loop/mod.rs:89: The wayland library could not be loaded
No backends configured.': krokiet/src/main.rs:77
   0: log_panics::Config::install_panic_hook::{{closure}}
   1: std::panicking::panic_with_hook
   2: std::panicking::panic_handler::{{closure}}
   3: std::sys::backtrace::__rust_end_short_backtrace
   4: __rustc::rust_begin_unwind
   5: core::panicking::panic_fmt
   6: core::result::unwrap_failed
   7: krokiet::main
   8: std::sys::backtrace::__rust_begin_short_backtrace
   9: std::rt::lang_start::{{closure}}
  10: std::rt::lang_start_internal
  11: main
  12: __libc_start_call_main
  13: __libc_start_main_alias_1
  14: _start
```

### Additional context

Although a workaround is to use the original Czkawka frontend, I have saved Krokiet results that are inaccessible through Czkawka. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.2222.b3aad468604d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/94vnm6alx3whxvgxxh5k0x3jiffy59yb-nixos-25.11.2222.b3aad468604d/nixos`

### Notify maintainers

    @yanganto @0x4A6F


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474963
