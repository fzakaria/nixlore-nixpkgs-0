From: "adamdicarlo0" <adamdicarlo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp3: Crashes when choosing Legacy Icons in Preferences
Date: Thu, 17 Jul 2025 19:10:32 +0000
Message-ID: <426184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426184
X-GitHub-Login: adamdicarlo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Gimp 3 crashes when trying to change Icon Theme to "Legacy".

### Steps to reproduce

1. Start GIMP
1. Choose either
   - Welcome window's *Personalize* tab, or
   - invoke Edit -> Preferences
1. Change *Icon Theme* to *Legacy*
1. GIMP crashes

### Expected behaviour

Icons change and app does not crash

### Screenshots

Welcome window:

https://github.com/user-attachments/assets/79327e65-aa63-429d-92a2-110df72a0e9e

Preferences window:

https://github.com/user-attachments/assets/391a3f83-430c-45ae-830f-796b4c02a325

### Relevant log output

See also collapsed stack trace under *Additional Context*.
```console
set device 'Wayland Pointer' to mode: disabled
[script-fu-test-sphere-v3] The catalog directory does not exist: /nix/store/isi4f5sqrnjwhg99pdm9c1xg9zavflk5-gimp-3.0.4/lib/gimp/3.0/plug-ins/test-sphere-v3/locale
[script-fu-test-sphere-v3] Override method set_i18n() for the plug-in to customize or disable localization.
[script-fu-test-sphere-v3] Localization disabled
set device 'Wayland Wheel Scrolling' to mode: disabled
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Legacy (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme Legacy (gtk-icon-theme-error-quark, 0)
gimp: fatal error: Aborted
/nix/store/isi4f5sqrnjwhg99pdm9c1xg9zavflk5-gimp-3.0.4/lib/gimp/3.0/plug-ins/script-fu/script-fu: fatal error: GIMP crashed

(script-fu:18319): LibGimp-WARNING **: 11:50:47.225: script-fu: gimp_flush(): error: Broken pipe
```
### Additional context

I am using sway 1.11. I don't know whether the crash reproduces in other DEs/WMs.

**Debug data provided by Gimp crash window**
```
GNU Image Manipulation Program version 3.0.4
git-describe: GIMP_3_0_4
Build: unknown rev 0 for linux
# C compiler #
gcc-14.3.0
# Libraries #
using babl version 0.1.114 (compiled against version 0.1.114)
using GEGL version 0.4.62 (compiled against version 0.4.62)
using GLib version 2.84.3 (compiled against version 2.84.3)
using GdkPixbuf version 2.42.12 (compiled against version 2.42.12)
using GTK+ version 3.24.49 (compiled against version 3.24.49)
using Pango version 1.56.3 (compiled against version 1.56.3)
using Fontconfig version 2.16.2 (compiled against version 2.16.2)
using Cairo version 1.18.4 (compiled against version 1.18.4)
using gexiv2 version 0.14.5 (compiled against version 0.14.5)
using exiv2 version 0.28.5

```
> fatal error: Aborted

Stack trace:
```
/nix/store/isi4f5sqrnjwhg99pdm9c1xg9zavflk5-gimp-3.0.4/lib/libgimpbase-3.0.so.0(gimp_stack_trace_print+0x501) [0x7fe8d2e55451]
gimp() [0x69fcec]
gimp() [0x6a0388]
gimp() [0x6a3441]
/nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7fe8d10419c0]
/nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6(+0x9cf3c) [0x7fe8d109cf3c]
/nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6(gsignal+0x1e) [0x7fe8d104190e]
/nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6(abort+0xdf) [0x7fe8d1028942]
/nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(+0x24102) [0x7fe8d2832102]
/nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(g_assertion_message_error+0xaf) [0x7fe8d28a4e0f]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x42a799) [0x7fe8d1a2a799]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x42acf8) [0x7fe8d1a2acf8]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x42b02e) [0x7fe8d1a2b02e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x44044b) [0x7fe8d1a4044b]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x440c27) [0x7fe8d1a40c27]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x513830) [0x7fe8d1b13830]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x3349f7) [0x7fe8d19349f7]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x320381) [0x7fe8d1920381]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x513830) [0x7fe8d1b13830]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x48fa39) [0x7fe8d1a8fa39]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x328ff3) [0x7fe8d1928ff3]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x48f857) [0x7fe8d1a8f857]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x513830) [0x7fe8d1b13830]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x4a1ea0) [0x7fe8d1aa1ea0]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x4a0b87) [0x7fe8d1aa0b87]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x32618d) [0x7fe8d192618d]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x380162) [0x7fe8d1980162]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x38555e) [0x7fe8d198555e]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x325577) [0x7fe8d1925577]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5125e6) [0x7fe8d1b125e6]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(gtk_widget_get_preferred_width+0x62) [0x7fe8d1b130d2]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x5e8c00) [0x7fe8d1be8c00]
/nix/store/jyyijm438kvbx1425hw00wx965jsgd9g-gtk+3-3.24.49/lib/libgtk-3.so.0(+0x317f92) [0x7fe8d1917f92]

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11.20250714.62e0f05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source`

### Notify maintainers

@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426184
