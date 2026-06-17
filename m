From: "andrewmoise" <andrewmoise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP crash on startup
Date: Wed, 17 Jun 2026 12:18:54 +0000
Message-ID: <532648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532648
X-GitHub-Login: andrewmoise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not much to say - I launched GIMP, and it crashed on startup. Debug data is below; this is when running on Hyprland.

```
GNU Image Manipulation Program version 3.2.4
git-describe: GIMP_3_2_4
Build: unknown rev 0 for linux
# C compiler #
gcc-15.2.0
# Libraries #
using babl version 0.1.126 (compiled against version 0.1.126)
using GEGL version 0.4.70 (compiled against version 0.4.70)
using GLib version 2.88.1 (compiled against version 2.88.1)
using GdkPixbuf version 2.44.6 (compiled against version 2.44.6)
using GTK+ version 3.24.52 (compiled against version 3.24.52)
using Pango version 1.57.1 (compiled against version 1.57.1)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8

```
> fatal error: Aborted

Stack trace:
```
/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4d6) [0x710300ba0536]
gimp(+0x2ff75c) [0x623e3acd075c]
gimp(+0x2ffde8) [0x623e3acd0de8]
gimp(+0x302db1) [0x623e3acd3db1]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x7102fee42790]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x9fdcc) [0x7102fee9fdcc]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(gsignal+0x1e) [0x7102fee4265e]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(abort+0x26) [0x7102fee29350]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(+0x240f8) [0x71030055a0f8]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_assertion_message_error+0xae) [0x7103005cec8e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1e8e59) [0x7102ff5e8e59]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1e966a) [0x7102ff5e966a]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1fed7b) [0x7102ff5fed7b]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7102ff540822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7102ff5458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1ff5a7) [0x7102ff5ff5a7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7102ff6d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7102ff6d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe5e3d) [0x7102ff4e5e3d]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7102ff540822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7102ff5458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xe51c7) [0x7102ff4e51c7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7102ff6d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7102ff6d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7102ff6d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7102ff6d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xdfff0) [0x7102ff4dfff0]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2aa9a7) [0x7102ff6aa9a7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7102ff6d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7102ff6d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7102ff540822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7102ff5458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21bc5b) [0x7102ff61bc5b]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d181e) [0x7102ff6d181e]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7102ff6d2302]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21b8ff) [0x7102ff61b8ff]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7102ff540822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7102ff5458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21ba8f) [0x7102ff61ba8f]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x140822) [0x7102ff540822]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1458e4) [0x7102ff5458e4]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x21bbce) [0x7102ff61bbce]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x2d1d5c) [0x7102ff6d1d5c]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x65) [0x7102ff6d1635]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x3899fe) [0x7102ff7899fe]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x389f4c) [0x7102ff789f4c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1d568) [0x710300ab1568]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_set_valist+0x21d) [0x710300ab6c8d]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_set+0xb7) [0x710300ab79b7]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_scrolled_window_set_hadjustment+0x166) [0x7102ff6b9bc6]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1d6df) [0x710300ab16df]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x200e8) [0x710300ab40e8]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_newv+0x258) [0x710300ab5a68]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xee087) [0x7102ff4ee087]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xef855) [0x7102ff4ef855]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf0812) [0x7102ff4f0812]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(+0x6a809) [0x7103005a0809]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x1222) [0x7103005a1c82]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf18c3) [0x7102ff4f18c3]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1da) [0x7102ff4ec07a]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_init_template+0xdd) [0x7102ff7a2e7d]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1b125e) [0x7102ff5b125e]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_type_create_instance+0x291) [0x710300ad0f41]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1ff74) [0x710300ab3f74]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_newv+0x258) [0x710300ab5a68]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xee087) [0x7102ff4ee087]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xef855) [0x7102ff4ef855]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf0812) [0x7102ff4f0812]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(+0x6a809) [0x7103005a0809]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_markup_parse_context_parse+0x1222) [0x7103005a1c82]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0xf18c3) [0x7102ff4f18c3]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_builder_extend_with_template+0x1da) [0x7102ff4ec07a]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(gtk_widget_init_template+0xdd) [0x7102ff7a2e7d]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1a77d6) [0x7102ff5a77d6]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_type_create_instance+0x247) [0x710300ad0ef7]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1ff74) [0x710300ab3f74]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x710300ab62bb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x710300ab666b]
/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/libgimpwidgets-3.0.so.0(gimp_color_profile_chooser_dialog_new+0x2c6) [0x710300830ea6]
gimp(+0x52545b) [0x623e3aef645b]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_type_create_instance+0x291) [0x710300ad0f41]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1ff74) [0x710300ab3f74]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_with_properties+0x24c) [0x710300ab567c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0xc9) [0x710300ab6699]
gimp(+0x51a4fb) [0x623e3aeeb4fb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2010a) [0x710300ab410a]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x710300ab62bb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x710300ab666b]
gimp(gimp_display_shell_new+0xd1) [0x623e3aee8af1]
gimp(gimp_display_new+0x151) [0x623e3aed50f1]
gimp(+0x347e64) [0x623e3ad18e64]
gimp(+0x340066) [0x623e3ad11066]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x19c) [0x710300aac1bc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2e74e) [0x710300ac274e]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2fbcc) [0x710300ac3bcc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x34) [0x710300ac9804]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x710300ac98cf]
gimp(gimp_restore+0x109) [0x623e3aad9229]
gimp(+0x2fec2c) [0x623e3accfc2c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x19c) [0x710300aac1bc]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532648
