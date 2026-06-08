From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission_4-gtk: No GSettings schemas are installed on the system
Date: Mon, 08 Jun 2026 02:14:43 +0000
Message-ID: <529356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529356
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Starting `transmission-gtk` results in a core dump

### Steps to reproduce

```
$ nix-shell -p transmission_4-gtk --run transmission-gtk

(transmission-gtk:4154): GLib-GIO-ERROR **: 04:11:16.709: No GSettings schemas are installed on the system
/tmp/nix-shell-4134-119841783/rc: line 3:  4154 Aborted                    (core dumped) transmission-gtk
```

### Expected behaviour

The application starts up

### Screenshots

_No response_

### Relevant log output

```console
Stack trace of thread 4154:
#0  0x000079662d29fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
#1  0x000079662d24265e raise (libc.so.6 + 0x4265e)
#2  0x000079662d229350 abort (libc.so.6 + 0x29350)
#3  0x000079662dcc20ee _g_log_abort.cold (libglib-2.0.so.0 + 0x240ee)
#4  0x000079662dd0dd7a g_log_default_handler (libglib-2.0.so.0 + 0x6fd7a)
#5  0x000079662dd0e026 g_logv (libglib-2.0.so.0 + 0x70026)
#6  0x000079662dd0e3bf g_log (libglib-2.0.so.0 + 0x703bf)
#7  0x000079662db1a070 g_settings_set_property (libgio-2.0.so.0 + 0x11a070)
#8  0x000079662e037568 object_set_property (libgobject-2.0.so.0 + 0x1d568)
#9  0x000079662e03a0e8 g_object_new_internal.part.0 (libgobject-2.0.so.0 + 0x200e8)
#10 0x000079662e03c2bb g_object_new_valist (libgobject-2.0.so.0 + 0x222bb)
#11 0x000079662e03c66b g_object_new (libgobject-2.0.so.0 + 0x2266b)
#12 0x000079662e7acbfc _gtk_file_chooser_get_settings_for_widget (libgtk-3.so.0 + 0x1acbfc)
#13 0x000079662e7ae950 gtk_file_chooser_widget_get_default_size (libgtk-3.so.0 + 0x1ae950)
#14 0x000079662e7a7a69 file_chooser_widget_default_size_changed (libgtk-3.so.0 + 0x1a7a69)
#15 0x000079662e0321bc g_closure_invoke (libgobject-2.0.so.0 + 0x181bc)
#16 0x000079662e04814a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
#17 0x000079662e049bcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
#18 0x000079662e04fb05 g_signal_emit_by_name (libgobject-2.0.so.0 + 0x35b05)
#19 0x000079662e035d0a g_cclosure_marshal_VOID__OBJECTv (libgobject-2.0.so.0 + 0x1bd0a)
#20 0x000079662e032446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
#21 0x000079662e049d11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
#22 0x000079662e04f804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
#23 0x000079662e04f8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
#24 0x000079662e98fff6 gtk_widget_propagate_hierarchy_changed_recurse (libgtk-3.so.0 + 0x38fff6)
#25 0x000079662e6e4f71 gtk_box_forall (libgtk-3.so.0 + 0xe4f71)
#26 0x000079662e990029 gtk_widget_propagate_hierarchy_changed_recurse (libgtk-3.so.0 + 0x390029)
#27 0x000079662e99382b _gtk_widget_propagate_hierarchy_changed (libgtk-3.so.0 + 0x39382b)
#28 0x000079662e9a26a5 gtk_widget_unparent (libgtk-3.so.0 + 0x3a26a5)
#29 0x000079662e6dfe50 gtk_bin_remove (libgtk-3.so.0 + 0xdfe50)
#30 0x000079662e035d0a g_cclosure_marshal_VOID__OBJECTv (libgobject-2.0.so.0 + 0x1bd0a)
#31 0x000079662e032446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
#32 0x000079662e049d11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
#33 0x000079662e04f804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
#34 0x000079662e04f8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
#35 0x000079662e7378a7 gtk_container_remove (libgtk-3.so.0 + 0x1378a7)
#36 0x000079662e998e4c gtk_widget_dispose (libgtk-3.so.0 + 0x398e4c)
#37 0x000079662e03ae0d g_object_run_dispose (libgobject-2.0.so.0 + 0x20e0d)
#38 0x000079662e9a68a9 gtk_window_forall (libgtk-3.so.0 + 0x3a68a9)
#39 0x000079662e7397f2 gtk_container_destroy (libgtk-3.so.0 + 0x1397f2)
#40 0x000079662e0320eb g_closure_invoke (libgobject-2.0.so.0 + 0x180eb)
#41 0x000079662e0485b5 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e5b5)
#42 0x000079662e049bcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
#43 0x000079662e04f804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
#44 0x000079662e04f8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
#45 0x000079662e998f2e gtk_widget_dispose (libgtk-3.so.0 + 0x398f2e)
#46 0x000079662e9ae326 gtk_window_dispose (libgtk-3.so.0 + 0x3ae326)
#47 0x000079662e03ae0d g_object_run_dispose (libgobject-2.0.so.0 + 0x20e0d)
#48 0x000079662e7aa643 gtk_file_chooser_native_finalize (libgtk-3.so.0 + 0x1aa643)
#49 0x000079662e038d00 g_object_unref (libgobject-2.0.so.0 + 0x1ed00)
#50 0x000079662e7a4600 gtk_file_chooser_button_destroy (libgtk-3.so.0 + 0x1a4600)
#51 0x000079662e0321bc g_closure_invoke (libgobject-2.0.so.0 + 0x181bc)
#52 0x000079662e0485b5 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e5b5)
#53 0x000079662e049bcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
#54 0x000079662e04f804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
#55 0x000079662e04f8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
#56 0x000079662e998f2e gtk_widget_dispose (libgtk-3.so.0 + 0x398f2e)
#57 0x000079662e03ae0d g_object_run_dispose (libgobject-2.0.so.0 + 0x20e0d)
#58 0x000079662f268cf7 _ZN3Gtk6Object19_release_c_instanceEv (libgtkmm-3.0.so.1 + 0x468cf7)
#59 0x000079662f18d2b3 _ZN3Gtk17FileChooserButtonD2Ev (libgtkmm-3.0.so.1 + 0x38d2b3)
#60 0x0000624787b2dbea _ZN10PathButtonD1Ev (/nix/store/jpy9vzrjgkfj3hvms9w0jjjixldbyxr3-transmission-4.1.1/bin/transmission-gtk + 0x195bea)
#61 0x0000624787a7ae36 _ZN11Application4Impl10on_startupEv (/nix/store/jpy9vzrjgkfj3hvms9w0jjjixldbyxr3-transmission-4.1.1/bin/transmission-gtk + 0xe2e36)
#62 0x000079662df050c3 _ZN3Gio17Application_Class16startup_callbackEP13_GApplication (libgiomm-2.4.so.1 + 0x1050c3)
#63 0x000079662e032446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11pre1011622.a799d3e3886d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/86qajb7wx25jji6mcmm7h26s7lsn0frl-nixos/nixos`

### Notify maintainers

@nyanloutre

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529356
