From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp 3.2.4 crashes during startup (NixOS unstable)
Date: Mon, 15 Jun 2026 16:02:50 +0000
Message-ID: <532005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532005
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happens on each start, no matter if I open it from a file's context menu or without a file.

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
> fatal error: Abgebrochen

Stack trace:
```
/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x4d6) [0x7905f5d10536]
/run/current-system/sw/bin/gimp-3.2(+0x2ff75c) [0x6128167ea75c]
/run/current-system/sw/bin/gimp-3.2(+0x2ffde8) [0x6128167eade8]
/run/current-system/sw/bin/gimp-3.2(+0x302db1) [0x6128167eddb1]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x42790) [0x7905f3e42790]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x9fdcc) [0x7905f3e9fdcc]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(gsignal+0x1e) [0x7905f3e4265e]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(abort+0x26) [0x7905f3e29350]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(+0x240ee) [0x7905f56c60ee]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_log_default_handler+0x10a) [0x7905f5711d7a]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_logv+0x256) [0x7905f5712026]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0(g_log+0x8f) [0x7905f57123bf]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgio-2.0.so.0(+0x11a095) [0x7905f531a095]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1d568) [0x7905f5821568]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x200e8) [0x7905f58240e8]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x7905f58262bb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x7905f582666b]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1acbfc) [0x7905f47acbfc]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1ae950) [0x7905f47ae950]
/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/lib/libgtk-3.so.0(+0x1a7a69) [0x7905f47a7a69]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x19c) [0x7905f581c1bc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2e14a) [0x7905f583214a]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2fbcc) [0x7905f5833bcc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit_by_name+0x205) [0x7905f5839b05]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1d568) [0x7905f5821568]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_setv+0x152) [0x7905f58267f2]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_set_property+0x1d) [0x7905f5827b3d]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1d568) [0x7905f5821568]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_set_valist+0x21d) [0x7905f5826c8d]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_set+0xb7) [0x7905f58279b7]
/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/libgimpwidgets-3.0.so.0(+0x30a24) [0x7905f5a30a24]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2010a) [0x7905f582410a]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x7905f58262bb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x7905f582666b]
/nix/store/ym8a4354bsj4hlnxsc30qbwvaq6ijcg4-gimp-3.2.4/lib/libgimpwidgets-3.0.so.0(gimp_color_profile_chooser_dialog_new+0x2c6) [0x7905f5a30ea6]
/run/current-system/sw/bin/gimp-3.2(+0x52545b) [0x612816a1045b]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_type_create_instance+0x291) [0x7905f5840f41]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x1ff74) [0x7905f5823f74]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_with_properties+0x24c) [0x7905f582567c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0xc9) [0x7905f5826699]
/run/current-system/sw/bin/gimp-3.2(+0x51a4fb) [0x612816a054fb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2010a) [0x7905f582410a]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new_valist+0x68b) [0x7905f58262bb]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_object_new+0x9b) [0x7905f582666b]
/run/current-system/sw/bin/gimp-3.2(gimp_display_shell_new+0xd1) [0x612816a02af1]
/run/current-system/sw/bin/gimp-3.2(gimp_display_new+0x151) [0x6128169ef0f1]
/run/current-system/sw/bin/gimp-3.2(+0x347e64) [0x612816832e64]
/run/current-system/sw/bin/gimp-3.2(+0x340066) [0x61281682b066]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x19c) [0x7905f581c1bc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2e74e) [0x7905f583274e]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2fbcc) [0x7905f5833bcc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x34) [0x7905f5839804]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7905f58398cf]
/run/current-system/sw/bin/gimp-3.2(gimp_restore+0x109) [0x6128165f3229]
/run/current-system/sw/bin/gimp-3.2(+0x2fec2c) [0x6128167e9c2c]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x19c) [0x7905f581c1bc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2e14a) [0x7905f583214a]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(+0x2fbcc) [0x7905f5833bcc]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x34) [0x7905f5839804]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7905f58398cf]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgio-2.0.so.0(g_application_activate+0xa6) [0x7905f53005b6]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgio-2.0.so.0(+0x100a20) [0x7905f5300a20]
/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgio-2.0.so.0(g_application_run+0x111) [0x7905f5300be1]
/run/current-system/sw/bin/gimp-3.2(app_run+0x20d) [0x6128167ea28d]
/run/current-system/sw/bin/gimp-3.2(main+0x39b) [0x6128165f11fb]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(+0x2b285) [0x7905f3e2b285]
/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6(__libc_start_main+0x88) [0x7905f3e2b338]
/run/current-system/sw/bin/gimp-3.2(_start+0x25) [0x6128165f1465]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532005
