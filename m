From: "meir" <meir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stremio-linux-shell: Crash due to failure to create mpv: null
Date: Fri, 18 Sep 2026 10:14:39 +0000
Message-ID: <564537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564537
X-GitHub-Login: meir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When launching stremio, the program crashes instantly.
Running it within the terminal shows the error log included.

### Steps to reproduce

- Run `stremio`.

### Expected behaviour

- Stremio launches with no issues

### Screenshots

_No response_

### Relevant log output
```console
Non-C locale detected. This is not supported.
Call 'setlocale(LC_NUMERIC, "C");' in your code.

thread 'main' (110524) panicked at src/app/video/imp.rs:44:10:
Failed to create mpv: Null
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread 'main' (110524) panicked at /rustc/59807616e1fa2540724bfbac14d7976d7e4a3860/library/core/src/panicking.rs:225:5:
panic in a function that cannot unwind
stack backtrace:
   0:     0x5cccf8276cf5 - <<std[e114a732dcca3553]::sys::backtrace::BacktraceLock>::print::DisplayBacktrace as core[3450ada48eaa0180]::fmt::Display>::fmt
   1:     0x5cccf82b8bda - core[3450ada48eaa0180]::fmt::write
   2:     0x5cccf8279046 - std[e114a732dcca3553]::io::default_write_fmt::<std[e114a732dcca3553]::sys::stdio::unix::Stderr>
   3:     0x5cccf827299c - std[e114a732dcca3553]::panicking::default_hook::{closure#0}
   4:     0x5cccf8274eb0 - std[e114a732dcca3553]::panicking::default_hook
   5:     0x5cccf827507b - std[e114a732dcca3553]::panicking::panic_with_hook
   6:     0x5cccf8272a7a - std[e114a732dcca3553]::panicking::panic_handler::{closure#0}
   7:     0x5cccf8272219 - std[e114a732dcca3553]::sys::backtrace::__rust_end_short_backtrace::<std[e114a732dcca3553]::panicking::panic_handler::{closure#0}, !>
   8:     0x5cccf8272e3d - __rustc[d8ff9d08a1174409]::rust_begin_unwind
   9:     0x5cccf7d7209d - core[3450ada48eaa0180]::panicking::panic_nounwind_fmt
  10:     0x5cccf7d7201b - core[3450ada48eaa0180]::panicking::panic_nounwind
  11:     0x5cccf7d721a7 - core[3450ada48eaa0180]::panicking::panic_cannot_unwind
  12:     0x5cccf7eabf0c - glib::subclass::types::instance_init::hc1d05fe54df4f8e7
  13:     0x781454c8ff41 - g_type_create_instance
  14:     0x781454c72f74 - g_object_new_internal.part.0
  15:     0x781454c7467c - g_object_new_with_properties
  16:     0x5cccf82591cf - glib::object::Object::new_internal::h1ca7661b37497e57
  17:     0x5cccf7eafa00 - <stremio_linux_shell::app::video::Video as core::default::Default>::default::h7fde8edc84131420
  18:     0x5cccf7f50adb - <stremio_linux_shell::app::imp::Application as gio::subclass::application::ApplicationImpl>::activate::h8d2e2fd278027c1a
  19:     0x5cccf7ee55d7 - gio::subclass::application::application_activate::ha386af62db0ae917
  20:     0x781454c6b436 - _g_closure_invoke_va
  21:     0x781454c82d11 - signal_emit_valist_unlocked
  22:     0x781454c88804 - g_signal_emit_valist
  23:     0x781454c888cf - g_signal_emit
  24:     0x781453d00136 - g_application_activate
  25:     0x781453d005a0 - g_application_real_local_command_line
  26:     0x5cccf7ee5a7f - gio::subclass::application::application_local_command_line::h62fbe752de986902
  27:     0x781453d00751 - g_application_run
  28:     0x5cccf7e9a2d9 - stremio_linux_shell::app::Application::run::hbd2c319fe0467106
  29:     0x5cccf7e7f48d - stremio_linux_shell::main::hbcecb7e08c9f1fe5
  30:     0x5cccf7ecc9a6 - std::sys::backtrace::__rust_begin_short_backtrace::hace0467d49d9f3dc
  31:     0x5cccf7e4281c - std::rt::lang_start::{{closure}}::h016222cf7447b8c8
  32:     0x5cccf8274b64 - std[e114a732dcca3553]::rt::lang_start_internal
  33:     0x5cccf7e97b0d - main
  34:     0x78144ae2b285 - __libc_start_call_main
  35:     0x78144ae2b338 - __libc_start_main_alias_2
  36:     0x5cccf7d72245 - _start
  37:                0x0 - <unknown>
thread caused non-unwinding panic. aborting.
(node:110527) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `node --trace-deprecation ...` to show where the warning was created)
(node:110527) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(node:110527) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please use Object.assign() instead.
(node:110527) [DEP0176] DeprecationWarning: fs.X_OK is deprecated, use fs.constants.X_OK instead
(node:110527) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
[1]    110524 abort (core dumped)  stremio
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0-rc2-cachyos, NixOS, 26.05 (Yarara), 26.05.20260910.d58a46e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/9g5ii96ynv0cgdnninnv0rw37w5aai63-source`

### Notify maintainers

@thunze
@fxzzi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564537
