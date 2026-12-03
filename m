From: "vessd" <vessd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: homebank: crash when opening split transaction dialog
Date: Thu, 03 Dec 2026 11:47:05 +0000
Message-ID: <597039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597039
X-GitHub-Login: vessd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When editing an existing transaction, opening the "Split transaction" dialog causes HomeBank to crash. The transaction editor itself opens successfully, the crash occurs specifically when attempting to open the split transaction dialog.

### Steps to reproduce

1. Open HomeBank.
2. Open an existing transaction for editing.
3. Click the "Split" button to open the "Split transaction" dialog.
4. HomeBank crashes.

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/ddb397fda8b255035d717e1d2b9170f57a8edfc7";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.homebank;
    };
}
```
### Expected behaviour

The "Split transaction" dialog should open successfully, allowing the user to view and edit the transaction splits without HomeBank crashing.

### Screenshots

_No response_

### Relevant log output

Stack trace
```console
           PID: 3105 (.homebank-wrapp)
           TID: 3105 (.homebank-wrapp)
           UID: 1000 (sergey)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Thu 2026-12-03 14:28:05 MSK (7s ago)
  Command Line: /etc/profiles/per-user/sergey/bin/homebank
    Executable: /nix/store/v2g9rk0grpnifwdg507kdj5jajrgp3sh-homebank-5.10.3/bin/.homebank-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-homebank@0a93105e53fd415fa291882e963d2c36.service
          Unit: user@1000.service
     User Unit: app-homebank@0a93105e53fd415fa291882e963d2c36.service
         Slice: user-1000.slice
     Owner UID: 1000 (sergey)
       Boot ID: 08c92ed6279d4245a6f9dbdb1256c610
    Machine ID: 974348d91915426297e0eb615d18fd08
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2ehomebank-wrapp.1000.08c92ed6279d4245a6f9dbdb1256c610.3105.1796297285000000.zst (present)
  Size on Disk: 3.7M
       Message: Process 3105 (.homebank-wrapp) of user 1000 dumped core.
                
                Module libdav1d.so.7 without build-id.
                Module librsvg-2.so.2 without build-id.
                Module libpixbufloader_svg.so without build-id.
                Module libdconfsettings.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libbz2.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libosp.so.5 without build-id.
                Module libz.so.1 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libofx.so.7 without build-id.
                Module .homebank-wrapped without build-id.
                Stack trace of thread 3105:
                #0  0x000074b0956a18ac __pthread_kill_implementation (libc.so.6 + 0xa18ac)
                #1  0x000074b0956428be raise (libc.so.6 + 0x428be)
                #2  0x000074b09562943f abort (libc.so.6 + 0x2943f)
                #3  0x000074b09562a49d __libc_message_impl.cold (libc.so.6 + 0x2a49d)
                #4  0x000074b0957393e0 __fortify_fail (libc.so.6 + 0x1393e0)
                #5  0x000074b09573a8d4 __stack_chk_fail (libc.so.6 + 0x13a8d4)
                #6  0x00005e601c41dd97 ui_split_dialog_compute (.homebank-wrapped + 0xbfd97)
                #7  0x00005e601c41f412 ui_split_dialog (.homebank-wrapped + 0xc1412)
                #8  0x00005e601c4185b7 ui_txn_cb_split_clicked (.homebank-wrapped + 0xba5b7)
                #9  0x000074b095bb0aae _g_closure_invoke_va (libgobject-2.0.so.0 + 0x19aae)
                #10 0x000074b095bc939b signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x3239b)
                #11 0x000074b095bce884 g_signal_emit_valist (libgobject-2.0.so.0 + 0x37884)
                #12 0x000074b095bce94f g_signal_emit (libgobject-2.0.so.0 + 0x3794f)
                #13 0x000074b0962fa1af gtk_real_button_released (libgtk-3.so.0 + 0xfa1af)
                #14 0x000074b095bb0aae _g_closure_invoke_va (libgobject-2.0.so.0 + 0x19aae)
                #15 0x000074b095bc939b signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x3239b)
                #16 0x000074b095bce884 g_signal_emit_valist (libgobject-2.0.so.0 + 0x37884)
                #17 0x000074b095bce94f g_signal_emit (libgobject-2.0.so.0 + 0x3794f)
                #18 0x000074b0962f7cf9 multipress_released_cb (libgtk-3.so.0 + 0xf7cf9)
                #19 0x000074b0962ac0ac _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv (libgtk-3.so.0 + 0xac0ac)
                #20 0x000074b095bb0aae _g_closure_invoke_va (libgobject-2.0.so.0 + 0x19aae)
                #21 0x000074b095bc939b signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x3239b)
                #22 0x000074b095bce884 g_signal_emit_valist (libgobject-2.0.so.0 + 0x37884)
                #23 0x000074b095bce94f g_signal_emit (libgobject-2.0.so.0 + 0x3794f)
                #24 0x000074b0963e9b94 gtk_gesture_multi_press_end (libgtk-3.so.0 + 0x1e9b94)
                #25 0x000074b095bb45df g_cclosure_marshal_VOID__BOXEDv (libgobject-2.0.so.0 + 0x1d5df)
                #26 0x000074b095bb0aae _g_closure_invoke_va (libgobject-2.0.so.0 + 0x19aae)
                #27 0x000074b095bc939b signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x3239b)
                #28 0x000074b095bce884 g_signal_emit_valist (libgobject-2.0.so.0 + 0x37884)
                #29 0x000074b095bce94f g_signal_emit (libgobject-2.0.so.0 + 0x3794f)
                #30 0x000074b0963e632d _gtk_gesture_check_recognized (libgtk-3.so.0 + 0x1e632d)
                #31 0x000074b0963e7d6b gtk_gesture_handle_event (libgtk-3.so.0 + 0x1e7d6b)
                #32 0x000074b0963ec06e gtk_gesture_single_handle_event (libgtk-3.so.0 + 0x1ec06e)
                #33 0x000074b0963a9d48 gtk_event_controller_handle_event (libgtk-3.so.0 + 0x1a9d48)
                #34 0x000074b0965b4a1c _gtk_widget_run_controllers (libgtk-3.so.0 + 0x3b4a1c)
                #35 0x000074b0962a52cd _gtk_marshal_BOOLEAN__BOXEDv (libgtk-3.so.0 + 0xa52cd)
                #36 0x000074b095bb0aae _g_closure_invoke_va (libgobject-2.0.so.0 + 0x19aae)
                #37 0x000074b095bc85e5 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x315e5)
                #38 0x000074b095bce884 g_signal_emit_valist (libgobject-2.0.so.0 + 0x37884)
                #39 0x000074b095bce94f g_signal_emit (libgobject-2.0.so.0 + 0x3794f)
                #40 0x000074b0965b64bd gtk_widget_event_internal.part.0 (libgtk-3.so.0 + 0x3b64bd)
                #41 0x000074b09643e8a0 propagate_event (libgtk-3.so.0 + 0x23e8a0)
                #42 0x000074b0964408e6 gtk_main_do_event (libgtk-3.so.0 + 0x2408e6)
                #43 0x000074b096a207ed _gdk_event_emit (libgdk-3.so.0 + 0x437ed)
                #44 0x000074b096a5cefa gdk_event_source_dispatch (libgdk-3.so.0 + 0x7fefa)
                #45 0x000074b095a8f734 g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x66734)
                #46 0x000074b095a930e8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6a0e8)
                #47 0x000074b095a93c0f g_main_loop_run (libglib-2.0.so.0 + 0x6ac0f)
                #48 0x000074b09638b2dd gtk_dialog_run (libgtk-3.so.0 + 0x18b2dd)
                #49 0x00005e601c41b069 ui_txn_window_external_edit (.homebank-wrapped + 0xbd069)
                #50 0x00005e601c38665f hub_ledger_action_txnedit (.homebank-wrapped + 0x2865f)
                #51 0x000074b095bb07e4 g_closure_invoke (libgobject-2.0.so.0 + 0x197e4)
                #52 0x000074b095bc76c9 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x306c9)
                #53 0x000074b095bc9260 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x32260)
                #54 0x000074b095bce884 g_signal_emit_valist (libgobject-2.0.so.0 + 0x37884)
                #55 0x000074b095bce94f g_signal_emit (libgobject-2.0.so.0 + 0x3794f)
                #56 0x000074b095d1471d g_simple_action_activate (libgio-2.0.so.0 + 0x11471d)
                #57 0x00005e601c386adb hub_ledger_onRowActivated (.homebank-wrapped + 0x28adb)
                #58 0x000074b0962aa676 _gtk_marshal_VOID__BOXED_OBJECTv (libgtk-3.so.0 + 0xaa676)
                #59 0x000074b095bb0aae _g_closure_invoke_va (libgobject-2.0.so.0 + 0x19aae)
                #60 0x000074b095bc939b signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x3239b)
                #61 0x000074b095bce884 g_signal_emit_valist (libgobject-2.0.so.0 + 0x37884)
                #62 0x000074b095bce94f g_signal_emit (libgobject-2.0.so.0 + 0x3794f)
                #63 0x000074b0965a3b54 gtk_tree_view_multipress_gesture_pressed (libgtk-3.so.0 + 0x3a3b54)
                
                Stack trace of thread 3106:
                #0  0x000074b0957295ed syscall (libc.so.6 + 0x1295ed)
                #1  0x000074b095ac9077 g_cond_wait (libglib-2.0.so.0 + 0xa0077)
                #2  0x000074b095a5349c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a49c)
                #3  0x000074b095a539c1 g_async_queue_pop (libglib-2.0.so.0 + 0x2a9c1)
                #4  0x000074b0955f0bc8 fc_thread_func (libpangoft2-1.0.so.0 + 0xebc8)
                #5  0x000074b095ac982e g_thread_proxy (libglib-2.0.so.0 + 0xa082e)
                #6  0x000074b09569f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000074b09572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3108:
                #0  0x000074b0956a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000074b09571c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x000074b095a93156 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6a156)
                #3  0x000074b095a9399f g_main_context_iteration (libglib-2.0.so.0 + 0x6a99f)
                #4  0x000074b095a939f1 glib_worker_main (libglib-2.0.so.0 + 0x6a9f1)
                #5  0x000074b095ac982e g_thread_proxy (libglib-2.0.so.0 + 0xa082e)
                #6  0x000074b09569f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000074b09572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3111:
                #0  0x000074b0956a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000074b09571c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x000074b095a93156 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6a156)
                #3  0x000074b095a9399f g_main_context_iteration (libglib-2.0.so.0 + 0x6a99f)
                #4  0x000074b0911a338d dconf_gdbus_worker_thread (libdconfsettings.so + 0xe38d)
                #5  0x000074b095ac982e g_thread_proxy (libglib-2.0.so.0 + 0xa082e)
                #6  0x000074b09569f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000074b09572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3110:
                #0  0x000074b0957295ed syscall (libc.so.6 + 0x1295ed)
                #1  0x000074b095ac9585 g_cond_wait_until (libglib-2.0.so.0 + 0xa0585)
                #2  0x000074b095a5345d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a45d)
                #3  0x000074b095a53b59 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2ab59)
                #4  0x000074b095aca023 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0xa1023)
                #5  0x000074b095ac982e g_thread_proxy (libglib-2.0.so.0 + 0xa082e)
                #6  0x000074b09569f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000074b09572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3107:
                #0  0x000074b0957295ed syscall (libc.so.6 + 0x1295ed)
                #1  0x000074b095ac9077 g_cond_wait (libglib-2.0.so.0 + 0xa0077)
                #2  0x000074b095a5349c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a49c)
                #3  0x000074b095ac9b74 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0xa0b74)
                #4  0x000074b095ac982e g_thread_proxy (libglib-2.0.so.0 + 0xa082e)
                #5  0x000074b09569f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x000074b09572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3109:
                #0  0x000074b0956a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000074b09571c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x000074b095a93156 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6a156)
                #3  0x000074b095a93c0f g_main_loop_run (libglib-2.0.so.0 + 0x6ac0f)
                #4  0x000074b095d4f43e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14f43e)
                #5  0x000074b095ac982e g_thread_proxy (libglib-2.0.so.0 + 0xa082e)
                #6  0x000074b09569f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000074b09572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                ELF object binary architecture: AMD x86-64
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.20261202.ddb397f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/20f0xzpzcavf2jd768lkr8w958c1bykc-source`
```
### Notify maintainers

@pSub
@frlan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597039
