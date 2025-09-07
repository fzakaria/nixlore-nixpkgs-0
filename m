From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: celeste: Crashes when Trying to connect with WebDav when filling in the Name field
Date: Sun, 07 Sep 2025 20:23:29 +0000
Message-ID: <441036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441036
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I installed the `celeste` package, and when I try to connect to webdav, it crashes as soon as I fill in the `Name` field. Filling in any other fields in that view is just fine. **The Flatpak of Celeste doesn't have this bug** *(instead has some problems with tray integration)*

### Steps to reproduce

1. Install the `celeste` package.
2. Start it
3. Set the Server Type to `WebDAV`
4. Type anything in the `Name` field
5. Freezes for a second and then crashes

### Expected behaviour

It should not crash

### Screenshots

https://github.com/user-attachments/assets/f0240cfb-be14-4506-8b34-4fe8f641eae5

### Relevant log output
```console
$ celeste

(process:37862): Gtk-WARNING **: 22:13:07.254: Unknown key gtk-modules in /home/snoweuph/.config/gtk-4.0/settings.ini

(process:37883): Gtk-WARNING **: 22:13:07.345: Unknown key gtk-modules in /home/snoweuph/.config/gtk-4.0/settings.ini

(celeste:37883): Adwaita-WARNING **: 22:13:08.341: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
2025/09/07 22:13:18 NOTICE: Config file "/home/snoweuph/.config/celeste/rclone.conf" not found - using defaults

thread 'main' panicked at src/rclone.rs:67:87:
called `Result::unwrap()` on an `Err` value: Error("invalid type: null, expected a sequence", line: 2, column: 16)
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: celeste::rclone::get_remotes
   4: <O as gtk4::auto::editable::EditableExt>::connect_changed::changed_trampoline
   5: g_closure_invoke
   6: signal_emit_unlocked_R.isra.0
   7: signal_emit_valist_unlocked
   8: g_signal_emit_valist
   9: g_signal_emit
  10: g_closure_invoke
  11: signal_emit_unlocked_R.isra.0
  12: signal_emit_valist_unlocked
  13: g_signal_emit_by_name
  14: end_change
  15: gtk_text_enter_text
  16: gtk_text_commit_cb
  17: g_cclosure_marshal_VOID__STRINGv
  18: _g_closure_invoke_va
  19: signal_emit_valist_unlocked
  20: g_signal_emit_by_name
  21: g_closure_invoke
  22: signal_emit_unlocked_R.isra.0
  23: signal_emit_valist_unlocked
  24: g_signal_emit_by_name
  25: no_sequence_matches
  26: gtk_im_context_simple_filter_keypress
  27: gtk_event_controller_key_handle_event
  28: gtk_event_controller_handle_event
  29: gtk_widget_run_controllers
  30: gtk_widget_event
  31: gtk_propagate_event_internal
  32: gtk_main_do_event
  33: _gdk_marshal_BOOLEAN__POINTERv
  34: gdk_surface_event_marshallerv
  35: _g_closure_invoke_va
  36: signal_emit_valist_unlocked
  37: g_signal_emit_valist
  38: g_signal_emit
  39: gdk_surface_handle_event
  40: gdk_wayland_event_source_dispatch
  41: g_main_context_dispatch_unlocked
  42: g_main_context_iterate_unlocked.isra.0
  43: g_main_loop_run
  44: glib::main_context_futures::<impl glib::auto::main_context::MainContext>::block_on
  45: celeste::login::login
  46: celeste::launch::launch
  47: <O as gio::auto::application::ApplicationExt>::connect_activate::activate_trampoline
  48: g_closure_invoke
  49: signal_emit_unlocked_R.isra.0
  50: signal_emit_valist_unlocked
  51: g_signal_emit_valist
  52: g_signal_emit
  53: g_application_real_local_command_line
  54: g_application_run
  55: <O as gio::application::ApplicationExtManual>::run_with_args
  56: celeste::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.

thread 'main' panicked at library/core/src/panicking.rs:218:5:
panic in a function that cannot unwind
stack backtrace:
   0:     0x55fc5ce95fd0 - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h9edbd6e38a8b0805
   1:     0x55fc5ceb8a83 - core::fmt::write::h7b1248e5e0c79c78
   2:     0x55fc5ce61c63 - std::io::Write::write_fmt::h5e301665499081bf
   3:     0x55fc5ce95e73 - std::sys::backtrace::BacktraceLock::print::h4a386d2ef944f43e
   4:     0x55fc5ce912bc - std::panicking::default_hook::{{closure}}::h61b7aa0fc15f236b
   5:     0x55fc5ce911c9 - std::panicking::default_hook::h2d21379b0b23a14f
   6:     0x55fc5ce917ef - std::panicking::rust_panic_with_hook::h100726ba9570b85a
   7:     0x55fc5ce965b6 - std::panicking::begin_panic_handler::{{closure}}::h141712493bfacf0c
   8:     0x55fc5ce961e9 - std::sys::backtrace::__rust_end_short_backtrace::h891003731531c924
   9:     0x55fc5ce9135d - rust_begin_unwind
  10:     0x55fc5c4d8ddd - core::panicking::panic_nounwind_fmt::ha2f9a57c040716ff
  11:     0x55fc5c4d8e72 - core::panicking::panic_nounwind::h9817f69376d9bbc4
  12:     0x55fc5c4d8f96 - core::panicking::panic_cannot_unwind::h0197944997fd9fc5
  13:     0x55fc5c6cdd84 - <O as gtk4::auto::editable::EditableExt>::connect_changed::changed_trampoline::h23d3acfee9484353
  14:     0x7f11ab935ec8 - g_closure_invoke
  15:     0x7f11ab94a8fb - signal_emit_unlocked_R.isra.0
  16:     0x7f11ab94c369 - signal_emit_valist_unlocked
  17:     0x7f11ab952022 - g_signal_emit_valist
  18:     0x7f11ab9520df - g_signal_emit
  19:     0x7f11ab935ec8 - g_closure_invoke
  20:     0x7f11ab94a8fb - signal_emit_unlocked_R.isra.0
  21:     0x7f11ab94c369 - signal_emit_valist_unlocked
  22:     0x7f11ab95230e - g_signal_emit_by_name
  23:     0x7f11a587ab81 - end_change
  24:     0x7f11a5883396 - gtk_text_enter_text
  25:     0x7f11a58834bc - gtk_text_commit_cb
  26:     0x7f11ab939106 - g_cclosure_marshal_VOID__STRINGv
  27:     0x7f11ab936101 - _g_closure_invoke_va
  28:     0x7f11ab94c4a1 - signal_emit_valist_unlocked
  29:     0x7f11ab95230e - g_signal_emit_by_name
  30:     0x7f11ab935ec8 - g_closure_invoke
  31:     0x7f11ab94a8fb - signal_emit_unlocked_R.isra.0
  32:     0x7f11ab94c369 - signal_emit_valist_unlocked
  33:     0x7f11ab95230e - g_signal_emit_by_name
  34:     0x7f11a57c9d27 - no_sequence_matches
  35:     0x7f11a57ca629 - gtk_im_context_simple_filter_keypress
  36:     0x7f11a577afd1 - gtk_event_controller_key_handle_event
  37:     0x7f11a5779faa - gtk_event_controller_handle_event
  38:     0x7f11a58db37c - gtk_widget_run_controllers
  39:     0x7f11a58e2dc6 - gtk_widget_event
  40:     0x7f11a57f2d4e - gtk_propagate_event_internal
  41:     0x7f11a57f32c3 - gtk_main_do_event
  42:     0x7f11a5a8ed7e - _gdk_marshal_BOOLEAN__POINTERv
  43:     0x7f11a5b2b0b9 - gdk_surface_event_marshallerv
  44:     0x7f11ab936101 - _g_closure_invoke_va
  45:     0x7f11ab94b711 - signal_emit_valist_unlocked
  46:     0x7f11ab952022 - g_signal_emit_valist
  47:     0x7f11ab9520df - g_signal_emit
  48:     0x7f11a5b2f2a7 - gdk_surface_handle_event
  49:     0x7f11a5aa680a - gdk_wayland_event_source_dispatch
  50:     0x7f11a51018de - g_main_context_dispatch_unlocked
  51:     0x7f11a5103b50 - g_main_context_iterate_unlocked.isra.0
  52:     0x7f11a51045c7 - g_main_loop_run
  53:     0x55fc5c5fa84f - glib::main_context_futures::<impl glib::auto::main_context::MainContext>::block_on::h51612d2adc56b9f5
  54:     0x55fc5c707cde - celeste::login::login::haf87ab6478a7d590
  55:     0x55fc5c5cce03 - celeste::launch::launch::h6aead3ab0396d242
  56:     0x55fc5c5a8881 - <O as gio::auto::application::ApplicationExt>::connect_activate::activate_trampoline::h621102dbd9223872
  57:     0x7f11ab935ec8 - g_closure_invoke
  58:     0x7f11ab94a8fb - signal_emit_unlocked_R.isra.0
  59:     0x7f11ab94c369 - signal_emit_valist_unlocked
  60:     0x7f11ab952022 - g_signal_emit_valist
  61:     0x7f11ab9520df - g_signal_emit
  62:     0x7f11a52f60b0 - g_application_real_local_command_line
  63:     0x7f11a52f6248 - g_application_run
  64:     0x55fc5c5a86d8 - <O as gio::application::ApplicationExtManual>::run_with_args::h20833d9df146fd11
  65:     0x55fc5c6afeb4 - celeste::main::h3bf9a76d50b2923b
  66:     0x55fc5c55b453 - std::sys::backtrace::__rust_begin_short_backtrace::h66eac504bebff6d0
  67:     0x55fc5c64c849 - std::rt::lang_start::{{closure}}::h8eeef646a61a16e8
  68:     0x55fc5ce6e965 - std::rt::lang_start_internal::he3cad277a2bdfe30
  69:     0x55fc5c6b2a05 - main
  70:     0x7f11a4e2a47e - __libc_start_call_main
  71:     0x7f11a4e2a539 - __libc_start_main_impl
  72:     0x55fc5c4d9495 - _start
  73:                0x0 - <unknown>
thread caused non-unwinding panic. aborting.

(celeste:37862): Adwaita-WARNING **: 22:13:20.154: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.05 (Warbler), 25.05.20250721.92c2e04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/fsfmxh9ls5a0p78ixchmi32axb8gsll6-source`

### Notify maintainers

@dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441036
