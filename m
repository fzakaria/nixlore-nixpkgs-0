From: "helpimnotdrowning" <helpimnotdrowning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp: crash "fatal error: Aborted" in splash/start screen
Date: Sun, 19 Apr 2026 03:08:25 +0000
Message-ID: <511297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511297
X-GitHub-Login: helpimnotdrowning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

GIMP crashes in the splash/loading screen and does not launch.

### Steps to reproduce

1. Install GIMP
2. Attempt to start it, either through the desktop entry or directly running `gimp`.
3. Observe crash

### Expected behaviour

GIMP opens normally

### Screenshots

https://github.com/user-attachments/assets/b0724739-de3c-45f1-bd32-3070fa2b07d0

### Relevant log output

Console output:
```console
(gimp:9263): Gdk-CRITICAL **: 22:04:20.501: gdk_device_get_source: assertion 'GDK_IS_DEVICE (device)' failed

(gimp:9263): Gdk-CRITICAL **: 22:04:20.501: gdk_device_get_source: assertion 'GDK_IS_DEVICE (device)' failed

(gimp:9263): Gdk-CRITICAL **: 22:04:20.501: gdk_device_get_device_type: assertion 'GDK_IS_DEVICE (device)' failed

(gimp:9263): Gdk-CRITICAL **: 22:04:20.501: gdk_device_get_name: assertion 'GDK_IS_DEVICE (device)' failed
/run/current-system/sw/bin/gimp: Gimp-Widgets-CRITICAL: gimp_device_info_new: assertion 'GDK_IS_DEVICE (device)' failed
/run/current-system/sw/bin/gimp: Gimp-Widgets-CRITICAL: gimp_device_info_set_default_tool: assertion 'GIMP_IS_DEVICE_INFO (info)' failed
/run/current-system/sw/bin/gimp: Gimp-Core-CRITICAL: gimp_container_add: assertion 'object != NULL' failed

(gimp:9263): GLib-GObject-CRITICAL **: 22:04:20.501: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

(gimp:9263): Gdk-CRITICAL **: 22:04:20.501: gdk_device_get_source: assertion 'GDK_IS_DEVICE (device)' failed
set device 'Button rebinding device (Eraser)' to mode: screen
set device 'Button rebinding device' to mode: screen
set device 'Wayland Pointer' to mode: disabled
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Legacy (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Legacy (gtk-icon-theme-error-quark, 0)
/run/current-system/sw/bin/gimp: fatal error: Aborted
/nix/store/mlm8hvh2vmw3fxn3fqzdsmyjqds3k4gc-gimp-3.0.4/lib/gimp/3.0/plug-ins/script-fu/script-fu: fatal error: GIMP crashed
```
Generated crash report:
```console
<!-- Copy-paste this whole debug data to report to developers -->



GNU Image Manipulation Program version 3.0.4
git-describe: GIMP_3_0_4
Build: unknown rev 0 for linux
# C compiler #
gcc-14.3.0
# Libraries #
using babl version 0.1.116 (compiled against version 0.1.116)
using GEGL version 0.4.64 (compiled against version 0.4.64)
using GLib version 2.86.3 (compiled against version 2.86.3)
using GdkPixbuf version 2.44.5 (compiled against version 2.44.5)
using GTK+ version 3.24.51 (compiled against version 3.24.51)
using Pango version 1.57.0 (compiled against version 1.57.0)
using Fontconfig version 2.17.1 (compiled against version 2.17.1)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.6 (compiled against version 0.14.6)
using exiv2 version 0.28.8


> fatal error: Aborted

Stack trace:


# Stack traces obtained from PID 8523 - Thread 8523 #

[New LWP 8560]
[New LWP 8555]
[New LWP 8541]
[New LWP 8540]
[New LWP 8539]
[New LWP 8538]
[New LWP 8537]
[New LWP 8536]
[New LWP 8535]
[New LWP 8534]
[New LWP 8533]
[New LWP 8532]
[New LWP 8531]
[New LWP 8530]
[New LWP 8529]
[New LWP 8528]
[New LWP 8527]
[New LWP 8526]
[New LWP 8525]
[New LWP 8524]
0x00007f4424114aca in ?? ()
  Id   Target Id                  Frame 
* 1    LWP 8523 ".gimp-3.0-wrapp" 0x00007f4424114aca in ?? ()
  2    LWP 8560 "pool-1"          0x00007f44241208bd in ?? ()
  3    LWP 8555 "[pango] fontcon" 0x00007f44241208bd in ?? ()
  4    LWP 8541 "async"           0x00007f44241208bd in ?? ()
  5    LWP 8540 "dconf worker"    0x00007f4424114a10 in ?? ()
  6    LWP 8539 "gdbus"           0x00007f4424114a10 in ?? ()
  7    LWP 8538 "pool-0"          0x00007f44241208bd in ?? ()
  8    LWP 8537 "gmain"           0x00007f4424114a10 in ?? ()
  9    LWP 8536 "pool-spawner"    0x00007f44241208bd in ?? ()
  10   LWP 8535 "worker"          0x00007f44241208bd in ?? ()
  11   LWP 8534 "worker"          0x00007f44241208bd in ?? ()
  12   LWP 8533 "worker"          0x00007f44241208bd in ?? ()
  13   LWP 8532 "worker"          0x00007f44241208bd in ?? ()
  14   LWP 8531 "worker"          0x00007f44241208bd in ?? ()
  15   LWP 8530 "worker"          0x00007f44241208bd in ?? ()
  16   LWP 8529 "worker"          0x00007f44241208bd in ?? ()
  17   LWP 8528 "worker"          0x00007f44241208bd in ?? ()
  18   LWP 8527 "worker"          0x00007f44241208bd in ?? ()
  19   LWP 8526 "worker"          0x00007f44241208bd in ?? ()
  20   LWP 8525 "worker"          0x00007f44241208bd in ?? ()
  21   LWP 8524 "[pango] fontcon" 0x00007f44241208bd in ?? ()

Thread 21 (LWP 8524 "[pango] fontcon"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 20 (LWP 8525 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 19 (LWP 8526 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 18 (LWP 8527 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 17 (LWP 8528 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 16 (LWP 8529 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 15 (LWP 8530 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 14 (LWP 8531 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 13 (LWP 8532 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 12 (LWP 8533 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 11 (LWP 8534 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 10 (LWP 8535 "worker"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 9 (LWP 8536 "pool-spawner"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 8 (LWP 8537 "gmain"):
#0  0x00007f4424114a10 in ?? ()
No symbol table info available.
#1  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 7 (LWP 8538 "pool-0"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758650 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 6 (LWP 8539 "gdbus"):
#0  0x00007f4424114a10 in ?? ()
No symbol table info available.
#1  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 5 (LWP 8540 "dconf worker"):
#0  0x00007f4424114a10 in ?? ()
No symbol table info available.
#1  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 4 (LWP 8541 "async"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 3 (LWP 8555 "[pango] fontcon"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758169 in ?? ()
No symbol table info available.
#2  0x000000000000000b in ?? ()
No symbol table info available.
#3  0x000055780fd3bf30 in ?? ()
No symbol table info available.
#4  0xffffffffffffffff in ?? ()
No symbol table info available.
#5  0x0000000000000001 in ?? ()
No symbol table info available.
#6  0x000055780fd3bf48 in ?? ()
No symbol table info available.
#7  0x000055780fd3bf38 in ?? ()
No symbol table info available.
#8  0x00007f4399362610 in ?? ()
No symbol table info available.
#9  0x00007f44256e8cab in ?? ()
No symbol table info available.
#10 0x000055780fd648d0 in ?? ()
No symbol table info available.
#11 0x000055780fd3bf30 in ?? ()
No symbol table info available.
#12 0x000055780fd3bf30 in ?? ()
No symbol table info available.
#13 0x00007f4394310470 in ?? ()
No symbol table info available.
#14 0x000000000000000b in ?? ()
No symbol table info available.
#15 0x00007ffd259039e0 in ?? ()
No symbol table info available.
#16 0x00007f4399362630 in ?? ()
No symbol table info available.
#17 0x00007f44256e91a8 in ?? ()
No symbol table info available.
#18 0x000055780fe8bfe0 in ?? ()
No symbol table info available.
#19 0x000055780fd3bf30 in ?? ()
No symbol table info available.
#20 0x00007f4399362670 in ?? ()
No symbol table info available.
#21 0x00007f4424fac935 in ?? ()
No symbol table info available.
#22 0x0000000000000000 in ?? ()
No symbol table info available.

Thread 2 (LWP 8560 "pool-1"):
#0  0x00007f44241208bd in ?? ()
No symbol table info available.
#1  0x00007f4425758650 in ?? ()
No symbol table info available.
#2  0x0000000000000000 in ?? ()
No symbol table info available.

Thread 1 (LWP 8523 ".gimp-3.0-wrapp"):
#0  0x00007f4424114aca in ?? ()
No symbol table info available.
#1  0x000000000000214b in ?? ()
No symbol table info available.
#2  0x00000000000000ff in ?? ()
No symbol table info available.
#3  0x00007ffd25900110 in ?? ()
No symbol table info available.
#4  0x0000000000000019 in ?? ()
No symbol table info available.
#5  0x00007ffd25900250 in ?? ()
No symbol table info available.
#6  0x00007f4425d0d25a in ?? ()
No symbol table info available.
#7  0x3fd9267000000000 in ?? ()
No symbol table info available.
#8  0x3fe36fa000002171 in ?? ()
No symbol table info available.
#9  0x000000000000214b in ?? ()
No symbol table info available.
#10 0x0000000000000000 in ?? ()
No symbol table info available.
[Inferior 1 (process 8523) detached]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12, NixOS, 25.11 (Xantusia), 25.11.20260413.7e495b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/74cc2id747d3rgf9hg4d6ip1xqf6p88h-source`

### Notify maintainers

@jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511297
