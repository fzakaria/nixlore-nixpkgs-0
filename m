From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: fails to launch on aarch64-darwin
Date: Mon, 02 Feb 2026 11:30:45 +0000
Message-ID: <486242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486242
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05, commit: eb8d947de7b05897b2b5f4117d184f9c9846cd06)

### Describe the bug

crashes on start with assertion: "Icon 'image-missing' not present in theme Adwaita"

### Steps to reproduce
```sh
nix profile add nixpkgs#inkscape
inkscape
```
### Expected behaviour

App launches normally

### Screenshots

_No response_

### Relevant log output
```console
<pre>
 0# Inkscape::Application::crash_handler(int) in /nix/store/bj2hav4la4dy1kz7kppy5dsf7kpvm92p-inkscape-1.4.3/lib/inkscape/libinkscape_base.1.4.3.0.dylib
 1# _sigtramp in /usr/lib/system/libsystem_platform.dylib
 2# pthread_kill in /usr/lib/system/libsystem_pthread.dylib
 3# abort in /usr/lib/system/libsystem_c.dylib
 4# g_assertion_message_expr in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libglib-2.0.0.dylib
 5# g_assertion_message_error in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libglib-2.0.0.dylib
 6# ensure_surface_for_gicon in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
 7# gtk_icon_helper_load_surface in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
 8# _gtk_icon_helper_get_size in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
 9# gtk_image_get_content_size in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
10# gtk_css_gadget_get_preferred_size in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
11# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
12# gtk_widget_query_size_for_orientation in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
13# gtk_css_gadget_get_preferred_size in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
14# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
15# gtk_widget_query_size_for_orientation in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
16# _gtk_widget_get_preferred_size_and_baseline in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
17# gtk_overlay_get_child_position in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
18# Gtk::Overlay::on_get_child_position(Gtk::Widget*, Gdk::Rectangle&) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
19# Gtk::Overlay_Class::get_child_position_callback(_GtkOverlay*, _GtkWidget*, _cairo_rectangle_int*) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
20# _gtk_marshal_BOOLEAN__OBJECT_BOXEDv in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
21# _g_closure_invoke_va in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
22# signal_emit_valist_unlocked in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
23# g_signal_emit in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
24# gtk_overlay_size_allocate in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
25# Gtk::Widget_Class::size_allocate_callback(_GtkWidget*, _cairo_rectangle_int*) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
26# gtk_widget_size_allocate_with_baseline in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
27# _gtk_window_set_allocation in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
28# gtk_window_size_allocate in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
29# Gtk::Widget_Class::size_allocate_callback(_GtkWidget*, _cairo_rectangle_int*) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
30# gtk_widget_size_allocate_with_baseline in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
31# gtk_window_realize in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
32# Gtk::Widget_Class::realize_callback(_GtkWidget*) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
33# _g_closure_invoke_va in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
34# signal_emit_valist_unlocked in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
35# g_signal_emit in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
36# gtk_widget_realize in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
37# gtk_window_show in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
38# Gtk::Widget_Class::show_callback(_GtkWidget*) in /nix/store/100znk14km2cs7cacdrwsac9hxf6053h-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
39# g_closure_invoke in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
40# signal_emit_unlocked_R in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
41# signal_emit_valist_unlocked in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
42# g_signal_emit in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
43# gtk_widget_show in /nix/store/s9d29bqv1987460ks3966rm6c16x019f-gtk+3-3.24.51/lib/libgtk-3.0.dylib
44# Inkscape::UI::Dialog::StartScreen::show_now() in /nix/store/bj2hav4la4dy1kz7kppy5dsf7kpvm92p-inkscape-1.4.3/lib/inkscape/libinkscape_base.1.4.3.0.dylib
45# InkscapeApplication::on_startup() in /nix/store/bj2hav4la4dy1kz7kppy5dsf7kpvm92p-inkscape-1.4.3/lib/inkscape/libinkscape_base.1.4.3.0.dylib
46# Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) in /nix/store/hx3vvsz1axspld9y79lyci01dhx6v42z-glibmm-2.66.8/lib/libglibmm-2.4.1.dylib
47# g_closure_invoke in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
48# signal_emit_unlocked_R in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
49# signal_emit_valist_unlocked in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
50# g_signal_emit in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgobject-2.0.0.dylib
51# g_application_register in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgio-2.0.0.dylib
52# g_application_real_local_command_line in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgio-2.0.0.dylib
53# g_application_run in /nix/store/yv21x42mbl8mgbgqbj7zyxk8zb1qcmbp-glib-2.86.3/lib/libgio-2.0.0.dylib
54# main in /nix/store/bj2hav4la4dy1kz7kppy5dsf7kpvm92p-inkscape-1.4.3/bin/.inkscape-wrapped
</pre>
<details><summary>System info</summary>
Inkscape 1.4.3 (0d15f75042, 2025-12-25)

                      Compile  (Run)
    GLib version:     2.86.3
    GTK version:      3.24.51 (3.24.51)
    glibmm version:   2.66.8
    gtkmm version:    3.24.10
    libxml2 version:  2.15.1
    libxslt version:  1.1.45
    Cairo version:    1.18.4 (1.18.4)
    Pango version:    1.57.0 (1.57.0)
    HarfBuzz version: 12.3.0 (12.3.0)

    OS version:       macOS 15.7.4 (24G512) arm64
</details>
```
### Additional context

Assertion appears to be related to missing icon:
```sh
❯ inkscape
Fontconfig error: Cannot load default config file: No such file: (null)
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Adwaita (gtk-icon-theme-error-quark, 0)

Emergency save activated!
Emergency save completed. Inkscape will close now.
If you can reproduce this crash, please file a bug at https://inkscape.org/report
with a detailed description of the steps leading to the crash, so we can fix it.
```
### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.1+2`
 - nixpkgs: `/nix/store/zf5443549y8x2bzq9jq8n2nrg21n3dqw-source`
```
### Notify maintainers

@jtojnar @x123 @Luflosi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [ ] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486242
