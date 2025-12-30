From: "taiseiue" <taiseiue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: fails to launch on aarch64-darwin
Date: Tue, 30 Dec 2025 05:57:43 +0000
Message-ID: <475236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475236
X-GitHub-Login: taiseiue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Inkscape built from Nix (Nixpkgs) crashes immediately after launch on macOS (ARM64).
The crash report shows a SIGABRT abort triggered by an assertion failure around GTK icon loading (ensure_surface_for_gicon / gtk_icon_helper_load_surface). It happens during Inkscape startup while showing the Start Screen.

### Steps to reproduce

1. Use Nix + Home Manager on macOS (Apple Silicon / ARM64) with flakes enabled.

2. Pin nixpkgs to nixos-unstable via flake.lock:
   - nixpkgs rev: c0b0e0fddf73fd517c3471e546c0df87a42d53f4
   - home-manager rev: d99b4ca5debaa082c7d76015aa2b7f3fc7e8b5f7

3. Add pkgs.inkscape to home.packages (or equivalent) in home.nix, then run home-manager switch (or equivalent).
4. Launch Inkscape (e.g. run inkscape from Terminal, or launch via .app/wrapper).
5. The app crashes immediately after launch (crash report shows SIGABRT around GTK icon helper).

### Expected behaviour

Inkscape should launch successfully and display the Start Screen/UI so it can be used normally.

### Screenshots

https://github.com/user-attachments/assets/c0f40a0b-5609-450b-b42e-c5459803685c

### Relevant log output
```console
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------
Process:             .inkscape-wrapped [28684]
Path:                /Volumes/VOLUME/*/.inkscape-wrapped
Identifier:          .inkscape-wrapped
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Foreground
Parent Process:      launchd [1]
Coalition:           org.nixos.Inkscape [19858]
User ID:             501

Date/Time:           2025-12-30 14:46:00.2528 +0900
Launch Time:         2025-12-30 14:45:58.9965 +0900
Hardware Model:      Mac14,2
OS Version:          macOS 26.1 (25B78)
Release Type:        User

Crash Reporter Key:  835CB612-3E85-47CF-2C57-E532FA7ECC78
Incident Identifier: 86776AC9-A3DD-4FB0-BFA7-392B3B7EE1EC

Sleep/Wake UUID:       AE20B09D-76E1-40DE-91E4-428818459C8D

Time Awake Since Boot: 200000 seconds
Time Since Wake:       2235 seconds

System Integrity Protection: enabled

Triggered by Thread: 0, Dispatch Queue: com.apple.main-thread

Exception Type:    EXC_CRASH (SIGABRT)
Exception Codes:   0x0000000000000000, 0x0000000000000000

Termination Reason:  Namespace SIGNAL, Code 6, Abort trap: 6
Terminating Process: .inkscape-wrapped [28684]


Application Specific Information:
abort() called


Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x188feb5b0 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x189025888 pthread_kill + 296
2   libsystem_c.dylib             	       0x188f2a850 abort + 124
3   libglib-2.0.0.dylib           	       0x10336388c g_assertion_message + 500
4   libglib-2.0.0.dylib           	       0x103363ec4 g_assertion_message_error + 216
5   libgtk-3.0.dylib              	       0x106a33ce4 ensure_surface_for_gicon + 568
6   libgtk-3.0.dylib              	       0x106a339ec gtk_icon_helper_load_surface + 636
7   libgtk-3.0.dylib              	       0x106a33f84 _gtk_icon_helper_get_size + 400
8   libgtk-3.0.dylib              	       0x106a4ece0 gtk_image_get_content_size + 88
9   libgtk-3.0.dylib              	       0x106987a70 gtk_css_gadget_get_preferred_size + 660
10  libgtkmm-3.0.1.dylib          	       0x105e4212c Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) + 192
11  libgtk-3.0.dylib              	       0x106b2dbac gtk_widget_query_size_for_orientation + 692
12  libgtk-3.0.dylib              	       0x106987a70 gtk_css_gadget_get_preferred_size + 660
13  libgtkmm-3.0.1.dylib          	       0x105e420f8 Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) + 140
14  libgtk-3.0.dylib              	       0x106b2dbac gtk_widget_query_size_for_orientation + 692
15  libgtk-3.0.dylib              	       0x106b2d348 _gtk_widget_get_preferred_size_and_baseline + 200
16  libgtk-3.0.dylib              	       0x106ab33d4 gtk_overlay_get_child_position + 68
17  libgtkmm-3.0.1.dylib          	       0x105dc7c9c Gtk::Overlay::on_get_child_position(Gtk::Widget*, Gdk::Rectangle&) + 124
18  libgtkmm-3.0.1.dylib          	       0x105dc6ef0 Gtk::Overlay_Class::get_child_position_callback(_GtkOverlay*, _GtkWidget*, _cairo_rectangle_int*) + 136
19  libgtk-3.0.dylib              	       0x1068de0b4 _gtk_marshal_BOOLEAN__OBJECT_BOXEDv + 180
20  libgobject-2.0.0.dylib        	       0x102cb4508 _g_closure_invoke_va + 228
21  libgobject-2.0.0.dylib        	       0x102ccf028 signal_emit_valist_unlocked + 1032
22  libgobject-2.0.0.dylib        	       0x102ccf858 g_signal_emit + 88
23  libgtk-3.0.dylib              	       0x106ab290c gtk_overlay_size_allocate + 276
24  libgtkmm-3.0.1.dylib          	       0x105e44180 Gtk::Widget_Class::size_allocate_callback(_GtkWidget*, _cairo_rectangle_int*) + 108
25  libgtk-3.0.dylib              	       0x106bf8578 gtk_widget_size_allocate_with_baseline + 1172
26  libgtk-3.0.dylib              	       0x106c168c4 _gtk_window_set_allocation + 260
27  libgtk-3.0.dylib              	       0x106c1f358 gtk_window_size_allocate + 44
28  libgtkmm-3.0.1.dylib          	       0x105e44180 Gtk::Widget_Class::size_allocate_callback(_GtkWidget*, _cairo_rectangle_int*) + 108
29  libgtk-3.0.dylib              	       0x106bf8578 gtk_widget_size_allocate_with_baseline + 1172
30  libgtk-3.0.dylib              	       0x106c1ed78 gtk_window_realize + 652
31  libgtkmm-3.0.1.dylib          	       0x105e44014 Gtk::Widget_Class::realize_callback(_GtkWidget*) + 80
32  libgobject-2.0.0.dylib        	       0x102cb4508 _g_closure_invoke_va + 228
33  libgobject-2.0.0.dylib        	       0x102ccf028 signal_emit_valist_unlocked + 1032
34  libgobject-2.0.0.dylib        	       0x102ccf858 g_signal_emit + 88
35  libgtk-3.0.dylib              	       0x106bf6920 gtk_widget_realize + 352
36  libgtk-3.0.dylib              	       0x106c1e558 gtk_window_show + 96
37  libgtkmm-3.0.1.dylib          	       0x105e43e1c Gtk::Widget_Class::show_callback(_GtkWidget*) + 80
38  libgobject-2.0.0.dylib        	       0x102cb4274 g_closure_invoke + 216
39  libgobject-2.0.0.dylib        	       0x102cd0228 signal_emit_unlocked_R + 932
40  libgobject-2.0.0.dylib        	       0x102ccf328 signal_emit_valist_unlocked + 1800
41  libgobject-2.0.0.dylib        	       0x102ccf858 g_signal_emit + 88
42  libgtk-3.0.dylib              	       0x106bf5f18 gtk_widget_show + 388
43  libinkscape_base.1.4.2.0.dylib	       0x104d12b18 Inkscape::UI::Dialog::StartScreen::show_now() + 176
44  libinkscape_base.1.4.2.0.dylib	       0x105036ba0 InkscapeApplication::on_startup() + 172
45  libglibmm-2.4.1.dylib         	       0x103fe5230 Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) + 52
46  libgobject-2.0.0.dylib        	       0x102cb4274 g_closure_invoke + 216
47  libgobject-2.0.0.dylib        	       0x102cd07c0 signal_emit_unlocked_R + 2364
48  libgobject-2.0.0.dylib        	       0x102ccf328 signal_emit_valist_unlocked + 1800
49  libgobject-2.0.0.dylib        	       0x102ccf858 g_signal_emit + 88
50  libgio-2.0.0.dylib            	       0x10624f750 g_application_register + 312
51  libgio-2.0.0.dylib            	       0x10625247c g_application_real_local_command_line + 1464
52  libgio-2.0.0.dylib            	       0x10625000c g_application_run + 484
53  .inkscape-wrapped             	       0x102ae2e40 main + 5628
54  dyld                          	       0x188c5dd54 start + 7184

Thread 1:

Thread 2:

Thread 3:: pool-spawner
0   libsystem_kernel.dylib        	       0x188fe64f8 __psynch_cvwait + 8
1   libsystem_pthread.dylib       	       0x1890260dc _pthread_cond_wait + 984
2   libglib-2.0.0.dylib           	       0x103366abc g_cond_wait + 44
3   libglib-2.0.0.dylib           	       0x1032f98fc g_async_queue_pop_intern_unlocked + 64
4   libglib-2.0.0.dylib           	       0x103368828 g_thread_pool_spawn_thread + 112
5   libglib-2.0.0.dylib           	       0x1033672a8 g_thread_proxy + 96
6   libsystem_pthread.dylib       	       0x189025c08 _pthread_start + 136
7   libsystem_pthread.dylib       	       0x189020ba8 thread_start + 8

Thread 4:: gmain
0   libsystem_kernel.dylib        	       0x188fede54 __select + 8
1   libglib-2.0.0.dylib           	       0x103347d68 g_poll + 456
2   libglib-2.0.0.dylib           	       0x1033356fc g_main_context_iterate_unlocked + 600
3   libglib-2.0.0.dylib           	       0x1033358ec g_main_context_iteration + 116
4   libglib-2.0.0.dylib           	       0x103337724 glib_worker_main + 48
5   libglib-2.0.0.dylib           	       0x1033672a8 g_thread_proxy + 96
6   libsystem_pthread.dylib       	       0x189025c08 _pthread_start + 136
7   libsystem_pthread.dylib       	       0x189020ba8 thread_start + 8

Thread 5:

Thread 6:

Thread 7:

Thread 8:: com.apple.NSEventThread
0   libsystem_kernel.dylib        	       0x188fe2c34 mach_msg2_trap + 8
1   libsystem_kernel.dylib        	       0x188ff5028 mach_msg2_internal + 76
2   libsystem_kernel.dylib        	       0x188feb98c mach_msg_overwrite + 484
3   libsystem_kernel.dylib        	       0x188fe2fb4 mach_msg + 24
4   CoreFoundation                	       0x1890c4b90 __CFRunLoopServiceMachPort + 160
5   CoreFoundation                	       0x1890c34e8 __CFRunLoopRun + 1188
6   CoreFoundation                	       0x18917d35c _CFRunLoopRunSpecificWithOptions + 532
7   AppKit                        	       0x18d55dcb4 _NSEventThread + 184
8   libsystem_pthread.dylib       	       0x189025c08 _pthread_start + 136
9   libsystem_pthread.dylib       	       0x189020ba8 thread_start + 8


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x0000000000000000   x1: 0x0000000000000000   x2: 0x0000000000000000   x3: 0x0000000000000000
    x4: 0x000000072ad1de80   x5: 0x0000000000000020   x6: 0xffffffffbfc007ff   x7: 0xfffff0003ffff800
    x8: 0xb06018dc703e901f   x9: 0xb06018dd85a1b09f  x10: 0x0000000000000002  x11: 0x0000010000000000
   x12: 0x00000000fffffffd  x13: 0x0000000000000000  x14: 0x0000000000000000  x15: 0x0000000000000000
   x16: 0x0000000000000148  x17: 0x00000001f6fed3e0  x18: 0x0000000000000000  x19: 0x0000000000000006
   x20: 0x0000000000000103  x21: 0x00000001f59f2160  x22: 0x000000072affd280  x23: 0x000000016d32cd78
   x24: 0x000000072a174b90  x25: 0x0000000d36029400  x26: 0x0000000000000000  x27: 0x0000000000000000
   x28: 0x000000072a633090   fp: 0x000000016d32ccd0   lr: 0x0000000189025888
    sp: 0x000000016d32ccb0   pc: 0x0000000188feb5b0 cpsr: 0x40001000
   far: 0x0000000000000000  esr: 0x56000080 (Syscall)

Binary Images:
       0x102ad0000 -        0x102ae3fff .inkscape-wrapped (*) <bafc38ed-2b40-3c9f-9c6a-cd51b47958aa> /Volumes/VOLUME/*/.inkscape-wrapped
       0x104590000 -        0x1053d3fff libinkscape_base.1.4.2.0.dylib (*) <51a304eb-9504-333f-a8c7-979901a0dc63> /Volumes/VOLUME/*/libinkscape_base.1.4.2.0.dylib
       0x102b20000 -        0x102b3bfff libboost_filesystem.dylib (*) <afb1f7f3-af89-3b49-b21b-0b38d0224ac4> /Volumes/VOLUME/*/libboost_filesystem.dylib
       0x102b04000 -        0x102b07fff libboost_atomic.dylib (*) <d53d87b0-41e4-3674-8157-0c7ae8a1777f> /Volumes/VOLUME/*/libboost_atomic.dylib
       0x102af8000 -        0x102afbfff libboost_system.dylib (*) <adf86187-9c08-3a9d-af5d-092d8cec31e0> /Volumes/VOLUME/*/libboost_system.dylib
       0x102b74000 -        0x102b83fff libpangocairo-1.0.0.dylib (*) <5161520f-7584-362c-aec1-0bf434ffd457> /Volumes/VOLUME/*/libpangocairo-1.0.0.dylib
       0x102e14000 -        0x102f17fff libcairo.2.dylib (*) <2650456c-eaff-32ed-961e-4cca9c745e7a> /Volumes/VOLUME/*/libcairo.2.dylib
       0x102b98000 -        0x102babfff libpangoft2-1.0.0.dylib (*) <e128a9fc-26b1-3d77-8fe6-c158ce7ad622> /Volumes/VOLUME/*/libpangoft2-1.0.0.dylib
       0x102c34000 -        0x102c87fff libpango-1.0.0.dylib (*) <7ed4a8f8-026a-354c-b619-6c96f36a7943> /Volumes/VOLUME/*/libpango-1.0.0.dylib
       0x102ca8000 -        0x102ceffff libgobject-2.0.0.dylib (*) <6943efe9-3a79-30c3-a40a-03f9ce6d6b7b> /Volumes/VOLUME/*/libgobject-2.0.0.dylib
       0x1030bc000 -        0x1031dbfff libharfbuzz.0.dylib (*) <c83526c6-69d5-3f60-9bef-2b060b288344> /Volumes/VOLUME/*/libharfbuzz.0.dylib
       0x102d0c000 -        0x102d4bfff libfontconfig.1.dylib (*) <a91a1009-d97e-3dbd-85b7-7ef4a2db27d7> /Volumes/VOLUME/*/libfontconfig.1.dylib
       0x103224000 -        0x1032cffff libfreetype.6.dylib (*) <bc7c2596-c5e8-30d5-b878-f39e60336bfa> /Volumes/VOLUME/*/libfreetype.6.dylib
       0x1035bc000 -        0x103813fff libgsl.28.dylib (*) <ea008f04-2797-30ce-81a2-e7046e3a068b> /Volumes/VOLUME/*/libgsl.28.dylib
       0x102d60000 -        0x102da3fff libgslcblas.0.dylib (*) <2973b1ff-0463-3469-9b5f-24d1ebbc0dc3> /Volumes/VOLUME/*/libgslcblas.0.dylib
       0x102b60000 -        0x102b63fff libgmodule-2.0.0.dylib (*) <31329c4f-4e24-3759-8574-119954466f02> /Volumes/VOLUME/*/libgmodule-2.0.0.dylib
       0x1032f0000 -        0x10340bfff libglib-2.0.0.dylib (*) <86b63a91-121d-3759-8030-4ebb9eb66611> /Volumes/VOLUME/*/libglib-2.0.0.dylib
       0x102f54000 -        0x102f77fff libgc.1.dylib (*) <d3a0158a-1507-3539-8574-bfec8e57b183> /Volumes/VOLUME/*/libgc.1.dylib
       0x102fb8000 -        0x103007fff liblcms2.2.dylib (*) <ed057dc7-f5c8-3d76-bc46-d3471de7fec0> /Volumes/VOLUME/*/liblcms2.2.dylib
       0x102bd8000 -        0x102be3fff libiconv.2.dylib (*) <0761956a-9436-33a8-a866-3b69fa204723> /Volumes/VOLUME/*/libiconv.2.dylib
       0x103bd4000 -        0x103e2ffff libpoppler.154.0.0.dylib (*) <ced8cd7d-ca39-3fc1-a754-f3091ed5bbf7> /Volumes/VOLUME/*/libpoppler.154.0.0.dylib
       0x103440000 -        0x10348ffff libpoppler-glib.8.31.0.dylib (*) <ebac84ae-18c5-3d17-8b69-15d89ecd537b> /Volumes/VOLUME/*/libpoppler-glib.8.31.0.dylib
       0x103020000 -        0x103037fff libwpg-0.3.3.dylib (*) <92a373a6-bec6-3bba-9583-f52f0fc59f7d> /Volumes/VOLUME/*/libwpg-0.3.3.dylib
       0x10304c000 -        0x10306bfff librevenge-0.0.0.dylib (*) <2f8eb1b8-197f-338f-bf44-3d65cc44a3b8> /Volumes/VOLUME/*/librevenge-0.0.0.dylib
       0x103088000 -        0x10309ffff librevenge-stream-0.0.0.dylib (*) <75a070e5-1ffc-31b7-90f8-9b1b6a22dcbf> /Volumes/VOLUME/*/librevenge-stream-0.0.0.dylib
       0x103888000 -        0x1038f7fff libvisio-0.1.1.dylib (*) <70691de4-5c50-3b1b-834d-f51af229961d> /Volumes/VOLUME/*/libvisio-0.1.1.dylib
       0x103930000 -        0x1039bbfff libcdr-0.1.1.dylib (*) <d04fef0d-8b51-381e-a22a-aa27677e6a6d> /Volumes/VOLUME/*/libcdr-0.1.1.dylib
       0x1039e4000 -        0x103a73fff libjpeg.62.4.0.dylib (*) <14373020-d777-3d4d-9bae-79a1e3235bc1> /Volumes/VOLUME/*/libjpeg.62.4.0.dylib
       0x1034c8000 -        0x1034f7fff libpng16.16.dylib (*) <b29bc091-c192-3f5a-b3d3-9a5b1a935152> /Volumes/VOLUME/*/libpng16.16.dylib
       0x102bc0000 -        0x102bc7fff libpotrace.0.dylib (*) <edd7c5c0-3663-3cad-a8f4-f9ffe594ef59> /Volumes/VOLUME/*/libpotrace.0.dylib
       0x105d1c000 -        0x105ec3fff libgtkmm-3.0.1.dylib (*) <394aa3fc-a42c-370c-8216-6c0f06222d2b> /Volumes/VOLUME/*/libgtkmm-3.0.1.dylib
       0x103554000 -        0x103577fff libatkmm-1.6.1.dylib (*) <cf09d680-e867-3d67-b8c4-6d67e72de497> /Volumes/VOLUME/*/libatkmm-1.6.1.dylib
       0x103ae8000 -        0x103b0ffff libgdkmm-3.0.1.dylib (*) <cb398e49-2d87-3467-8495-73898eba303e> /Volumes/VOLUME/*/libgdkmm-3.0.1.dylib
       0x1040f8000 -        0x1041c7fff libgiomm-2.4.1.dylib (*) <a1239d28-e91f-3555-a44c-aa42b4630270> /Volumes/VOLUME/*/libgiomm-2.4.1.dylib
       0x103504000 -        0x103517fff libpangomm-1.4.1.dylib (*) <c825726d-8ea1-3334-92ce-4482b9ca6461> /Volumes/VOLUME/*/libpangomm-1.4.1.dylib
       0x103fb8000 -        0x103ffbfff libglibmm-2.4.1.dylib (*) <137997b6-519d-3233-8832-cfaa29c26caf> /Volumes/VOLUME/*/libglibmm-2.4.1.dylib
       0x103a88000 -        0x103a9bfff libcairomm-1.0.1.dylib (*) <ce950787-2ce4-3456-8f90-4da92ff522b6> /Volumes/VOLUME/*/libcairomm-1.0.1.dylib
       0x102bf0000 -        0x102bf3fff libsigc-2.0.0.dylib (*) <000f0755-b010-3280-af4e-587327832ff8> /Volumes/VOLUME/*/libsigc-2.0.0.dylib
       0x1068d0000 -        0x106edffff libgtk-3.0.dylib (*) <9af82ba9-1bb5-3b64-acc6-cc3e4cba2bfc> /Volumes/VOLUME/*/libgtk-3.0.dylib
       0x103b4c000 -        0x103b6bfff libatk-1.0.0.dylib (*) <c5c4d332-1405-337f-8bc4-ce68a148b105> /Volumes/VOLUME/*/libatk-1.0.0.dylib
       0x106188000 -        0x106307fff libgio-2.0.0.dylib (*) <6f4550b8-49a4-372c-8a51-5d6b932d6dbf> /Volumes/VOLUME/*/libgio-2.0.0.dylib
       0x104388000 -        0x104407fff libgdk-3.0.dylib (*) <d82d8a12-f8db-3dfc-ab7d-d0623693e742> /Volumes/VOLUME/*/libgdk-3.0.dylib
       0x102c18000 -        0x102c2bfff libz.1.3.1.dylib (*) <621d5e49-87ce-30ef-9864-bcb00226c955> /Volumes/VOLUME/*/libz.1.3.1.dylib
       0x103f20000 -        0x103f43fff libgdk_pixbuf-2.0.0.dylib (*) <c281673a-45b4-3560-8f48-c4d3e55fd37b> /Volumes/VOLUME/*/libgdk_pixbuf-2.0.0.dylib
       0x102bfc000 -        0x102bfffff libcairo-gobject.2.dylib (*) <12bd9cd0-2a03-3795-9072-d681124ddcd3> /Volumes/VOLUME/*/libcairo-gobject.2.dylib
       0x103f58000 -        0x103f83fff libxslt.1.dylib (*) <40b6c0dc-a4a4-344b-88bc-8b15b34e9209> /Volumes/VOLUME/*/libxslt.1.dylib
       0x106390000 -        0x10648bfff libxml2.16.dylib (*) <1fe14243-086f-3a3f-9be0-7dbf89c5b514> /Volumes/VOLUME/*/libxml2.16.dylib
       0x1064bc000 -        0x10653ffff libepoxy.0.dylib (*) <3e2aaf21-2193-3dcc-9cf3-e38d39ac83e2> /Volumes/VOLUME/*/libepoxy.0.dylib
       0x104050000 -        0x10407bfff libintl.8.dylib (*) <c96796f0-7315-30ee-8062-1f8641f47c85> /Volumes/VOLUME/*/libintl.8.dylib
       0x1065e4000 -        0x10669ffff lib2geom.1.4.0.dylib (*) <cc8866f9-aae9-3a6c-8df4-ca438ec49ae1> /Volumes/VOLUME/*/lib2geom.1.4.0.dylib
       0x103b80000 -        0x103b9bfff libfribidi.0.dylib (*) <dd878394-fd39-3270-a549-5acbdfdebf35> /Volumes/VOLUME/*/libfribidi.0.dylib
       0x1035a8000 -        0x1035affff libthai.0.dylib (*) <6f74166d-1313-30bb-9efa-75d2963053c5> /Volumes/VOLUME/*/libthai.0.dylib
       0x1066d8000 -        0x106783fff libpcre2-8.0.dylib (*) <268876fc-0bd4-3167-af21-763ae3335289> /Volumes/VOLUME/*/libpcre2-8.0.dylib
       0x1030ac000 -        0x1030affff libcharset.1.dylib (*) <3dea980b-b19b-31b3-ba37-26cff1320629> /Volumes/VOLUME/*/libcharset.1.dylib
       0x103ba8000 -        0x103bbbfff libffi.7.dylib (*) <39ed5959-caf6-34aa-814e-d881d55d6d7c> /Volumes/VOLUME/*/libffi.7.dylib
       0x1040c0000 -        0x1040e7fff libresolv.9.dylib (*) <56e8885e-61f2-30d9-95f3-1d91917ecc89> /Volumes/VOLUME/*/libresolv.9.dylib
       0x103540000 -        0x103547fff libdatrie.1.dylib (*) <9d0a5fc3-d71d-3dd4-ade1-171debfe3df1> /Volumes/VOLUME/*/libdatrie.1.dylib
       0x104088000 -        0x1040a3fff libgraphite2.3.2.1.dylib (*) <facadba4-06d0-3416-a3f6-1a4a5f56dcd0> /Volumes/VOLUME/*/libgraphite2.3.2.1.dylib
       0x103f98000 -        0x103fa7fff libbz2.1.dylib (*) <e045502c-7066-3ce4-a184-686ef60813ae> /Volumes/VOLUME/*/libbz2.1.dylib
       0x103ad0000 -        0x103adbfff libbrotlidec.1.1.0.dylib (*) <cf06a922-c128-3eb5-a7ba-34438505b0b2> /Volumes/VOLUME/*/libbrotlidec.1.1.0.dylib
       0x1042f8000 -        0x104317fff libbrotlicommon.1.1.0.dylib (*) <fd784435-2b8d-30d2-9ac6-702ff76ad127> /Volumes/VOLUME/*/libbrotlicommon.1.1.0.dylib
       0x104350000 -        0x104373fff libexpat.1.11.1.dylib (*) <26f8d9d8-78b3-3f8e-afbb-b640d49af6eb> /Volumes/VOLUME/*/libexpat.1.11.1.dylib
       0x106794000 -        0x10689ffff libX11.6.dylib (*) <a595d078-0e32-3d47-8601-bfbc89303025> /Volumes/VOLUME/*/libX11.6.dylib
       0x104320000 -        0x10432ffff libXext.6.dylib (*) <cefb1480-5748-3f97-a9b3-d7229abe212c> /Volumes/VOLUME/*/libXext.6.dylib
       0x1042d0000 -        0x1042d7fff libXrender.1.dylib (*) <5db223a1-109b-3831-a5b9-5740380aeba6> /Volumes/VOLUME/*/libXrender.1.dylib
       0x104470000 -        0x104487fff libxcb.1.1.0.dylib (*) <70541137-9165-3612-a49b-212ef7654a8e> /Volumes/VOLUME/*/libxcb.1.1.0.dylib
       0x104458000 -        0x10445ffff libxcb-render.0.0.0.dylib (*) <d808e80f-547d-39d3-a3aa-5e2cee90015d> /Volumes/VOLUME/*/libxcb-render.0.0.0.dylib
       0x103abc000 -        0x103abffff libxcb-shm.0.0.0.dylib (*) <ba9a70b2-6fb4-3e7f-b1d6-d8ba77c87079> /Volumes/VOLUME/*/libxcb-shm.0.0.0.dylib
       0x107020000 -        0x1070bbfff libpixman-1.0.dylib (*) <9607bfd5-2a96-346b-b793-f5e9741e440c> /Volumes/VOLUME/*/libpixman-1.0.dylib
       0x1040b0000 -        0x1040b3fff libXau.6.dylib (*) <4db13895-83ad-36df-8771-e001b93805e7> /Volumes/VOLUME/*/libXau.6.dylib
       0x102c0c000 -        0x102c0ffff libXdmcp.6.dylib (*) <3524d3bd-27b6-34e7-a6a5-2f8bcb43ce4e> /Volumes/VOLUME/*/libXdmcp.6.dylib
       0x1070d8000 -        0x10718ffff libcurl.4.dylib (*) <93ef7cc4-33fa-37eb-a005-49af323c1ba2> /Volumes/VOLUME/*/libcurl.4.dylib
       0x104500000 -        0x104553fff libopenjp2.2.5.4.dylib (*) <26c2f32a-5e5a-3bcc-8d0a-4d0d8a47492a> /Volumes/VOLUME/*/libopenjp2.2.5.4.dylib
       0x107224000 -        0x10726ffff libssl3.dylib (*) <39974b60-4f5e-38c6-a0fb-905bb6aa73cf> /Volumes/VOLUME/*/libssl3.dylib
       0x1044cc000 -        0x1044e7fff libsmime3.dylib (*) <aa91197d-468e-3f58-997b-f7e1e006a99c> /Volumes/VOLUME/*/libsmime3.dylib
       0x1073b4000 -        0x107497fff libnss3.dylib (*) <443988c4-3e36-3623-818a-3e503c25cb44> /Volumes/VOLUME/*/libnss3.dylib
       0x10728c000 -        0x1072abfff libnssutil3.dylib (*) <3b655ed8-9554-3eee-aa7e-d61b42c44dfe> /Volumes/VOLUME/*/libnssutil3.dylib
       0x1042e4000 -        0x1042e7fff libplds4.dylib (*) <170f0f99-17d5-36f0-b1a2-df511dadb26f> /Volumes/VOLUME/*/libplds4.dylib
       0x10433c000 -        0x10433ffff libplc4.dylib (*) <a69c5331-8a9c-3791-acc8-81707e7a7ebd> /Volumes/VOLUME/*/libplc4.dylib
       0x1072c4000 -        0x1072ebfff libnspr4.dylib (*) <71a30abb-304e-32d1-85e4-83f3e2a9fa6a> /Volumes/VOLUME/*/libnspr4.dylib
       0x1074dc000 -        0x107557fff libtiff.6.2.0.dylib (*) <9d501da1-d672-3791-b989-1a7ab70d891b> /Volumes/VOLUME/*/libtiff.6.2.0.dylib
       0x107304000 -        0x10732ffff libcares.2.dylib (*) <4429dc61-e200-3137-80cc-51b0ba054f65> /Volumes/VOLUME/*/libcares.2.dylib
       0x1071f0000 -        0x107213fff libnghttp3.9.4.0.dylib (*) <be928fac-8510-3d0d-908c-023fbb77bea5> /Volumes/VOLUME/*/libnghttp3.9.4.0.dylib
       0x104440000 -        0x104447fff libngtcp2_crypto_ossl.0.0.0.dylib (*) <40093f25-d16c-3d9e-9dc8-72ec187271b6> /Volumes/VOLUME/*/libngtcp2_crypto_ossl.0.0.0.dylib
       0x107570000 -        0x1075b3fff libngtcp2.16.7.0.dylib (*) <87a8befe-1a10-33fb-b75b-15f8d7944d90> /Volumes/VOLUME/*/libngtcp2.16.7.0.dylib
       0x107344000 -        0x107367fff libnghttp2.14.dylib (*) <76d83daf-0c4e-3260-92c3-db5ec8f073fa> /Volumes/VOLUME/*/libnghttp2.14.dylib
       0x1075c8000 -        0x1075f7fff libidn2.0.dylib (*) <07957cef-eeb5-36ba-82e1-f4e59e3214f5> /Volumes/VOLUME/*/libidn2.0.dylib
       0x107650000 -        0x107687fff libssh2.1.dylib (*) <430b4a7c-1ce9-300b-8363-60e8b4f784ae> /Volumes/VOLUME/*/libssh2.1.dylib
       0x104564000 -        0x104573fff libpsl.5.dylib (*) <17ed464a-6e72-304f-a9d2-11c9101661e4> /Volumes/VOLUME/*/libpsl.5.dylib
       0x107798000 -        0x10784ffff libssl.3.dylib (*) <3a69d079-cac8-3427-b896-22c2740ec8cd> /Volumes/VOLUME/*/libssl.3.dylib
       0x107da8000 -        0x108163fff libcrypto.3.dylib (*) <e15faceb-1cf1-3ef4-b821-4c1a36507749> /Volumes/VOLUME/*/libcrypto.3.dylib
       0x1076ec000 -        0x107723fff libgssapi_krb5.2.2.dylib (*) <d700ac6f-2461-3c6b-9509-7d46e1a81d47> /Volumes/VOLUME/*/libgssapi_krb5.2.2.dylib
       0x107934000 -        0x1079c3fff libzstd.1.5.7.dylib (*) <4f362e78-3734-3c2f-b82e-fa40c896f769> /Volumes/VOLUME/*/libzstd.1.5.7.dylib
       0x1082bc000 -        0x10849bfff libunistring.5.dylib (*) <3a9b362e-cb0b-3d36-b157-ae07dd0a3a19> /Volumes/VOLUME/*/libunistring.5.dylib
       0x107ad0000 -        0x107bb3fff libiconv.2.dylib (*) <2ada4d46-173e-3730-8fba-8746b4114f46> /Volumes/VOLUME/*/libiconv.2.dylib
       0x107bc8000 -        0x107c57fff libkrb5.3.3.dylib (*) <e47bc3da-362b-3dce-a392-a93a0e1df65e> /Volumes/VOLUME/*/libkrb5.3.3.dylib
       0x107378000 -        0x10739bfff libk5crypto.3.1.dylib (*) <a5e0555f-7627-3686-b202-739f3cd1195e> /Volumes/VOLUME/*/libk5crypto.3.1.dylib
       0x1044a0000 -        0x1044a3fff libcom_err.3.0.dylib (*) <4bea9f34-5f08-3a9f-a8c3-ee66d4b5f6c6> /Volumes/VOLUME/*/libcom_err.3.0.dylib
       0x10457c000 -        0x104583fff libkrb5support.1.1.dylib (*) <e29b79ed-ff59-3a26-af5a-a7b5eb5e207c> /Volumes/VOLUME/*/libkrb5support.1.1.dylib
       0x1071bc000 -        0x1071cbfff libdeflate.0.dylib (*) <38ca11b2-9f92-3625-98c0-767d8d18973c> /Volumes/VOLUME/*/libdeflate.0.dylib
       0x107c94000 -        0x107d2bfff libLerc.4.dylib (*) <686fc65f-ce83-35bf-b2d9-24b2eb8c0841> /Volumes/VOLUME/*/libLerc.4.dylib
       0x10769c000 -        0x1076bffff liblzma.5.dylib (*) <4acaa41e-1562-3666-83af-a473ba131946> /Volumes/VOLUME/*/liblzma.5.dylib
       0x1079d8000 -        0x107a47fff libwebp.7.2.0.dylib (*) <ae00386a-a4dc-385d-b551-87b108b5e3e2> /Volumes/VOLUME/*/libwebp.7.2.0.dylib
       0x1071d8000 -        0x1071dffff libsharpyuv.0.1.2.dylib (*) <c9b924d5-7777-3bde-a813-0bb56777656f> /Volumes/VOLUME/*/libsharpyuv.0.1.2.dylib
       0x108584000 -        0x1085f7fff libwpd-0.10.10.dylib (*) <ac867d40-0e3a-3f0b-9909-e4cf371d8dd0> /Volumes/VOLUME/*/libwpd-0.10.10.dylib
       0x108850000 -        0x1089d3fff libicuuc.76.1.dylib (*) <23180ae3-ba43-3173-83df-639fa6869e3f> /Volumes/VOLUME/*/libicuuc.76.1.dylib
       0x10a8fc000 -        0x10c75ffff libicudata.76.1.dylib (*) <3e897931-06de-3284-8a22-31567b406064> /Volumes/VOLUME/*/libicudata.76.1.dylib
       0x108dc4000 -        0x108feffff libicui18n.76.1.dylib (*) <75940774-21e9-3d2f-949d-eb8a1c4acede> /Volumes/VOLUME/*/libicui18n.76.1.dylib
       0x107604000 -        0x107613fff libdouble-conversion.3.3.0.dylib (*) <1d37838f-de5c-3e42-b70e-dce69622ca4a> /Volumes/VOLUME/*/libdouble-conversion.3.3.0.dylib
       0x10777c000 -        0x107783fff libiconv_std.dylib (*) <4c0b82ac-6048-3e45-a84a-d9225813efe9> /Volumes/VOLUME/*/libiconv_std.dylib
       0x1076dc000 -        0x1076dffff libUTF8.dylib (*) <0cf02596-d3e8-32a7-8c1a-13b81ad72b48> /Volumes/VOLUME/*/libUTF8.dylib
       0x1073a8000 -        0x1073abfff libmapper_none.dylib (*) <bca65bfe-9efd-3777-9380-4cf52c13123d> /Volumes/VOLUME/*/libmapper_none.dylib
       0x107894000 -        0x107897fff libmapper_646.dylib (*) <6b1a2540-d034-3de6-b1dc-41b4525bf6b3> /Volumes/VOLUME/*/libmapper_646.dylib
       0x108834000 -        0x10883ffff libobjc-trampolines.dylib (*) <f8bd9069-8c4f-37ea-af9a-2b1060f54e4f> /usr/lib/libobjc-trampolines.dylib
       0x11eab8000 -        0x11f277fff com.apple.AGXMetalG14G (341.11) <d5177a6e-d1e5-3aa6-9291-236f50f90fbe> /System/Library/Extensions/AGXMetalG14G.bundle/Contents/MacOS/AGXMetalG14G
       0x188fe2000 -        0x18901e49f libsystem_kernel.dylib (*) <9fe7c84d-0c2b-363f-bee5-6fd76d67a227> /usr/lib/system/libsystem_kernel.dylib
       0x18901f000 -        0x18902babb libsystem_pthread.dylib (*) <e95973b8-824c-361e-adf4-390747c40897> /usr/lib/system/libsystem_pthread.dylib
       0x188eb1000 -        0x188f33047 libsystem_c.dylib (*) <9f5bd98b-9367-3594-933b-16f392c2a5f8> /usr/lib/system/libsystem_c.dylib
       0x188c55000 -        0x188cf3f63 dyld (*) <b50f5a1a-be81-3068-92e1-3554f2be478a> /usr/lib/dyld
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
       0x189065000 -        0x1895ababf com.apple.CoreFoundation (6.9) <3c4a3add-9e48-33da-82ee-80520e6cbe3b> /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
       0x18d4ae000 -        0x18ebdab9f com.apple.AppKit (6.9) <3c0949bb-e361-369a-80b7-17440eb09e98> /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit

External Modification Summary:
  Calls made by other processes targeting this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by all processes on this machine:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0

VM Region Summary:
ReadOnly portion of Libraries: Total=1.8G resident=0K(0%) swapped_out_or_unallocated=1.8G(100%)
Writable regions: Total=131.5M written=609K(0%) resident=609K(0%) swapped_out=0K(0%) unallocated=130.9M(100%)

                                VIRTUAL   REGION 
REGION TYPE                        SIZE    COUNT (non-coalesced) 
===========                     =======  ======= 
Activity Tracing                   256K        1 
CG image                            16K        1 
CoreGraphics                        16K        1 
CoreServices                       256K        1 
Foundation                          16K        1 
Kernel Alloc Once                   32K        1 
MALLOC                           116.9M       21 
MALLOC guard page                 3872K        4 
STACK GUARD                       56.1M        9 
Stack                             12.2M        9 
VM_ALLOCATE                        720K       15 
__AUTH                            5663K      620 
__AUTH_CONST                      86.3M      996 
__CTF                               824        1 
__DATA                            29.9M     1043 
__DATA_CONST                      38.6M     1113 
__DATA_DIRTY                      8220K      858 
__FONT_DATA                        2352        1 
__INFO_FILTER                         8        1 
__LINKEDIT                       615.4M      116 
__OBJC_RO                         78.3M        1 
__OBJC_RW                         2567K        1 
__TEXT                             1.2G     1138 
__TPRO_CONST                       128K        2 
dyld private memory                256K        2 
mapped file                      262.2M       35 
page table in kernel               609K        1 
shared memory                      880K       16 
===========                     =======  ======= 
TOTAL                              2.5G     6009
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/f70pi2jc6vf8fg6arvnnjrxv881biayb-source

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@jtojnar @x123 @Luflosi

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475236
