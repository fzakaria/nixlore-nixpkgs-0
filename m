From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: no audio
Date: Sat, 24 Jan 2026 06:47:51 +0000
Message-ID: <477714.c3793988689@nixpkgs.nixlore.dev>
In-Reply-To: <477714@nixpkgs.nixlore.dev>
References: <477714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477714#issuecomment-3793988689
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's why I'm asking if you could check with a different program

Sorry, i did not notice that you meant `pwvucontrol` and not `pavucontrol`. it looks very similar. thanks for your patience with me

there i actually see the sink, but there it is silent and when i try to change the volume in the GUI, it crashes

https://github.com/user-attachments/assets/74094646-f3f6-485d-9975-4b2f18d72dcd
```
$ nix-shell -p pwvucontrol

[nix-shell:~]$ RUST_BACKTRACE=1 pwvucontrol
[2026-01-24 07:40:05.233] [MANGOHUD] [info] [blacklist.cpp:83] process '.pwvucontrol-wrapped' is blacklisted in MangoHud

thread 'main' (532563) panicked at src/backend/pwnodeobject/mixerapi.rs:46:79:
Max
stack backtrace:
   0: __rustc::rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::option::expect_failed
   3: pwvucontrol::backend::pwnodeobject::mixerapi::<impl pwvucontrol::backend::pwnodeobject::PwNodeObject>::send_volume_using_mixerapi
   4: <pwvucontrol::backend::pwnodeobject::imp::PwNodeObject as glib::subclass::object::ObjectImpl>::set_property
   5: glib::subclass::object::set_property
   6: object_set_property
   7: g_object_setv
   8: g_object_set_property
   9: on_target_notify
  10: g_closure_invoke
  11: signal_emit_unlocked_R.isra.0
  12: signal_emit_valist_unlocked
  13: g_signal_emit_valist
  14: g_signal_emit
  15: g_object_dispatch_properties_changed
  16: g_object_notify_queue_thaw
  17: g_object_setv
  18: g_object_set_property
  19: on_target_notify
  20: g_closure_invoke
  21: signal_emit_unlocked_R.isra.0
  22: signal_emit_valist_unlocked
  23: g_signal_emit_valist
  24: g_signal_emit
  25: g_object_dispatch_properties_changed
  26: gtk_adjustment_dispatch_properties_changed
  27: g_object_notify_by_pspec
  28: gtk_range_real_change_value
  29: _gtk_marshal_BOOLEAN__ENUM_DOUBLEv
  30: _g_closure_invoke_va
  31: signal_emit_valist_unlocked
  32: g_signal_emit_valist
  33: g_signal_emit
  34: update_slider_position
  35: gtk_range_click_gesture_pressed
  36: _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv
  37: _g_closure_invoke_va
  38: signal_emit_valist_unlocked
  39: g_signal_emit_valist
  40: g_signal_emit
  41: gtk_gesture_click_begin
  42: g_cclosure_marshal_VOID__BOXEDv
  43: _g_closure_invoke_va
  44: signal_emit_valist_unlocked
  45: g_signal_emit_valist
  46: g_signal_emit
  47: _gtk_gesture_check_recognized
  48: gtk_gesture_handle_event
  49: gtk_gesture_single_handle_event
  50: gtk_event_controller_handle_event
  51: gtk_widget_run_controllers
  52: gtk_propagate_event_internal
  53: gtk_main_do_event
  54: _gdk_marshal_BOOLEAN__POINTERv
  55: gdk_surface_event_marshallerv
  56: _g_closure_invoke_va
  57: signal_emit_valist_unlocked
  58: g_signal_emit_valist
  59: g_signal_emit
  60: gdk_surface_handle_event
  61: gdk_wayland_event_source_dispatch
  62: g_main_context_dispatch_unlocked
  63: g_main_context_iterate_unlocked.isra.0
  64: g_main_context_iteration
  65: g_application_run
  66: pwvucontrol::application::PwvucontrolApplication::run
  67: pwvucontrol::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.

thread 'main' (532563) panicked at library/core/src/panicking.rs:225:5:
panic in a function that cannot unwind
stack backtrace:
   0:     0x55a5cdcbb09c - <std::sys::backtrace::BacktraceLock::print::DisplayBacktrace as core::fmt::Display>::fmt::h97fb6610f56dfc08
   1:     0x55a5cdceab3f - core::fmt::write::h9136135b32f30016
   2:     0x55a5cdccf68d - std::io::Write::write_fmt::h88f642fc161ea70b
   3:     0x55a5cdcba103 - std::sys::backtrace::BacktraceLock::print::hdc1d1cbac2d2f5bf
   4:     0x55a5cdccc52c - std::panicking::default_hook::{{closure}}::h324e042fbf76f6d6
   5:     0x55a5cdccc40c - std::panicking::default_hook::h5897f072e00526e4
   6:     0x55a5cdccc791 - std::panicking::panic_with_hook::hf5deea2fc5d79056
   7:     0x55a5cdcba436 - std::panicking::panic_handler::{{closure}}::h3678cfe4e749a213
   8:     0x55a5cdcba219 - std::sys::backtrace::__rust_end_short_backtrace::hf98377857d9e9cf7
   9:     0x55a5cdcc8c3d - __rustc[bd3b3f48d2381c32]::rust_begin_unwind
  10:     0x55a5cdc1079d - core::panicking::panic_nounwind_fmt::ha99a5d9a625fbbf0
  11:     0x55a5cdc106e2 - core::panicking::panic_nounwind::h669bb2b30c97c414
  12:     0x55a5cdc108f7 - core::panicking::panic_cannot_unwind::h0935d3662f319acd
  13:     0x55a5cdc68af1 - glib::subclass::object::set_property::he51b288cbfbd7cb4
  14:     0x7f242c2da5b9 - object_set_property
  15:     0x7f242c2df602 - g_object_setv
  16:     0x7f242c2e08fd - g_object_set_property
  17:     0x7f242c2ce9d7 - on_target_notify
  18:     0x7f242c2d549e - g_closure_invoke
  19:     0x7f242c2eae1b - signal_emit_unlocked_R.isra.0
  20:     0x7f242c2ec95a - signal_emit_valist_unlocked
  21:     0x7f242c2f27ed - g_signal_emit_valist
  22:     0x7f242c2f28bf - g_signal_emit
  23:     0x7f242c2d9a54 - g_object_dispatch_properties_changed
  24:     0x7f242c2dbcf8 - g_object_notify_queue_thaw
  25:     0x7f242c2df6c1 - g_object_setv
  26:     0x7f242c2e08fd - g_object_set_property
  27:     0x7f242c2ce9d7 - on_target_notify
  28:     0x7f242c2d549e - g_closure_invoke
  29:     0x7f242c2eae1b - signal_emit_unlocked_R.isra.0
  30:     0x7f242c2ec95a - signal_emit_valist_unlocked
  31:     0x7f242c2f27ed - g_signal_emit_valist
  32:     0x7f242c2f28bf - g_signal_emit
  33:     0x7f242c2d9a54 - g_object_dispatch_properties_changed
  34:     0x7f242af15ce0 - gtk_adjustment_dispatch_properties_changed
  35:     0x7f242c2de183 - g_object_notify_by_pspec
  36:     0x7f242b03fdb5 - gtk_range_real_change_value
  37:     0x7f242aef8980 - _gtk_marshal_BOOLEAN__ENUM_DOUBLEv
  38:     0x7f242c2d5731 - _g_closure_invoke_va
  39:     0x7f242c2ebc4e - signal_emit_valist_unlocked
  40:     0x7f242c2f27ed - g_signal_emit_valist
  41:     0x7f242c2f28bf - g_signal_emit
  42:     0x7f242b03eac1 - update_slider_position
  43:     0x7f242b040fb6 - gtk_range_click_gesture_pressed
  44:     0x7f242aefd0f8 - _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv
  45:     0x7f242c2d5731 - _g_closure_invoke_va
  46:     0x7f242c2ecaf2 - signal_emit_valist_unlocked
  47:     0x7f242c2f27ed - g_signal_emit_valist
  48:     0x7f242c2f28bf - g_signal_emit
  49:     0x7f242afbdc22 - gtk_gesture_click_begin
  50:     0x7f242c2d8b21 - g_cclosure_marshal_VOID__BOXEDv
  51:     0x7f242c2d5731 - _g_closure_invoke_va
  52:     0x7f242c2ecaf2 - signal_emit_valist_unlocked
  53:     0x7f242c2f27ed - g_signal_emit_valist
  54:     0x7f242c2f28bf - g_signal_emit
  55:     0x7f242afba35e - _gtk_gesture_check_recognized
  56:     0x7f242afbbae5 - gtk_gesture_handle_event
  57:     0x7f242afbf01f - gtk_gesture_single_handle_event
  58:     0x7f242af85928 - gtk_event_controller_handle_event
  59:     0x7f242b0f6836 - gtk_widget_run_controllers
  60:     0x7f242b0047ad - gtk_propagate_event_internal
  61:     0x7f242b004d63 - gtk_main_do_event
  62:     0x7f242b2d218a - _gdk_marshal_BOOLEAN__POINTERv
  63:     0x7f242b382c66 - gdk_surface_event_marshallerv
  64:     0x7f242c2d5731 - _g_closure_invoke_va
  65:     0x7f242c2ebc4e - signal_emit_valist_unlocked
  66:     0x7f242c2f27ed - g_signal_emit_valist
  67:     0x7f242c2f28bf - g_signal_emit
  68:     0x7f242b386db9 - gdk_surface_handle_event
  69:     0x7f242b2e7a12 - gdk_wayland_event_source_dispatch
  70:     0x7f242bf01a2d - g_main_context_dispatch_unlocked
  71:     0x7f242bf04eb8 - g_main_context_iterate_unlocked.isra.0
  72:     0x7f242bf0574f - g_main_context_iteration
  73:     0x7f242c0feda5 - g_application_run
  74:     0x55a5cdc2f3e9 - pwvucontrol::application::PwvucontrolApplication::run::h7375b0f49ea5ee45
  75:     0x55a5cdc27949 - pwvucontrol::main::h046d522b1aa84c65
  76:     0x55a5cdc81956 - std::sys::backtrace::__rust_begin_short_backtrace::h88cca8f5fee3b44e
  77:     0x55a5cdc87f6c - std::rt::lang_start::{{closure}}::h328b99dbb93f08fa
  78:     0x55a5cdcca115 - std::rt::lang_start_internal::h1536f6da427acac8
  79:     0x55a5cdc2d9ed - main
  80:     0x7f242aa2a4d8 - __libc_start_call_main
  81:     0x7f242aa2a59b - __libc_start_main_alias_1
  82:     0x55a5cdc10af5 - _start
  83:                0x0 - <unknown>
thread caused non-unwinding panic. aborting.
Aborted                    (core dumped) RUST_BACKTRACE=1 pwvucontrol
```
