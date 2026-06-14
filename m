From: "kortschak" <kortschak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch-ui: crashes with SIGABRT when opening file chooser dialog
Date: Sun, 14 Jun 2026 05:53:03 +0000
Message-ID: <531565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531565
X-GitHub-Login: kortschak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`opensnitch-ui` crashes with SIGABRT when the user opens a file chooser dialog. The crash does not occur when the application is launched from the command line, only when launched from a desktop session; from the autostart or system tray.

### Steps to reproduce

1. Open the OpenSnitch UI from the launcher.
2. Open the main window from the tray indicator.
3. Export rules from the hamburger menu (top left).
4. 💥

### Expected behaviour

A file browser dialog and the ability to export the rules.

### Screenshots

_No response_

### Relevant log output

The log line immediately before the dump (from a different instance of the crash):
```
python3.13[3329]: Settings schema 'org.gtk.Settings.FileChooser' is not installed
```
```console
systemd-coredump[3841]: Process 3337 (.opensnitch-ui-) of user 1000 dumped core.
                                                   
            Module libibus-1.0.so.5 without build-id.
            Module im-ibus.so without build-id.
            Module pyasn_radix.cpython-313-x86_64-linux-gnu.so without build-id.
            Module _dbus_glib_bindings.cpython-313-x86_64-linux-gnu.so without build-id.
            Module _dbus_bindings.cpython-313-x86_64-linux-gnu.so without build-id.
            Module libdconfsettings.so without build-id.
            Module libdatrie.so.1 without build-id.
            Module libxml2.so.16 without build-id.
            Module libjson-glib-1.0.so.0 without build-id.
            Module libjpeg.so.62 without build-id.
            Module libxcb-shm.so.0 without build-id.
            Module libxcb-render.so.0 without build-id.
            Module libXrender.so.1 without build-id.
            Module libthai.so.0 without build-id.
            Module libXinerama.so.1 without build-id.
            Module libXrandr.so.2 without build-id.
            Module libXcomposite.so.1 without build-id.
            Module libXdamage.so.1 without build-id.
            Module libXcursor.so.1 without build-id.
            Module libXfixes.so.3 without build-id.
            Module libtinysparql-3.0.so.0 without build-id.
            Module libXi.so.6 without build-id.
            Module libepoxy.so.0 without build-id.
            Module libfribidi.so.0 without build-id.
            Module libpangoft2-1.0.so.0 without build-id.
            Module libpango-1.0.so.0 without build-id.
            Module libpangocairo-1.0.so.0 without build-id.
            Module _message.cpython-313-x86_64-linux-gnu.so without build-id.
            Module _speedups.cpython-313-x86_64-linux-gnu.so without build-id.
            Module liblzma.so.5 without build-id.
            Module QtSql.abi3.so without build-id.
            Module libcares.so.2 without build-id.
            Module cygrpc.cpython-313-x86_64-linux-gnu.so without build-id.
            Module libunistring.so.5 without build-id.
            Module libselinux.so.1 without build-id.
            Module libpsl.so.5 without build-id.
            Module libssh2.so.1 without build-id.
            Module libidn2.so.0 without build-id.
            Module libnghttp2.so.14 without build-id.
            Module libngtcp2.so.16 without build-id.
            Module libngtcp2_crypto_ossl.so.0 without build-id.
            Module libnghttp3.so.9 without build-id.
            Module libduktape.so.207 without build-id.
            Module libffi.so.8 without build-id.
            Module libpxbackend-1.0.so without build-id.
            Module libkeyutils.so.1 without build-id.
            Module libkrb5support.so.0 without build-id.
            Module libcom_err.so.3 without build-id.
            Module libk5crypto.so.3 without build-id.
            Module libkrb5.so.3 without build-id.
            Module libproxy.so.1 without build-id.
            Module libgssapi_krb5.so.2 without build-id.
            Module QtNetwork.abi3.so without build-id.
            Module QtGui.abi3.so without build-id.
            Module QtCore.abi3.so without build-id.
            Module sip.cpython-313-x86_64-linux-gnu.so without build-id.
            Module libXdmcp.so.6 without build-id.
            Module libXau.so.6 without build-id.
            Module libbrotlicommon.so.1 without build-id.
            Module libgomp.so.1 without build-id.
            Module libgraphite2.so.3 without build-id.
            Module libpcre2-8.so.0 without build-id.
            Module libxcb.so.1 without build-id.
            Module libexpat.so.1 without build-id.
            Module libbrotlidec.so.1 without build-id.
            Module libbz2.so.1 without build-id.
            Module libGLdispatch.so.0 without build-id.
            Module libXext.so.6 without build-id.
            Module libzstd.so.1 without build-id.
            Module libpcre2-16.so.0 without build-id.
            Module libb2.so.1 without build-id.
            Module libdouble-conversion.so.3 without build-id.
            Module libicudata.so.76 without build-id.
            Module libicuuc.so.76 without build-id.
            Module libicui18n.so.76 without build-id.
            Module libz.so.1 without build-id.
            Module libfreetype.so.6 without build-id.
            Module libmd4c.so.0 without build-id.
            Module libharfbuzz.so.0 without build-id.
            Module libpng16.so.16 without build-id.
            Module libX11.so.6 without build-id.
            Module libfontconfig.so.1 without build-id.
            Module libEGL.so.1 without build-id.
            Module libvulkan.so without build-id.
            Module libxkbcommon.so.0 without build-id.
            Module libstdc++.so.6 without build-id.
            Module libOpenGL.so.0 without build-id.
            Module libGLX.so.0 without build-id.
            Module QtWidgets.abi3.so without build-id.
            Module libgcc_s.so.1 without build-id.
            Stack trace of thread 3337:
            #0  0x000070323be9fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
            #1  0x000070323be4265e raise (libc.so.6 + 0x4265e)
            #2  0x000070323be29350 abort (libc.so.6 + 0x29350)
            #3  0x00007032392c20ee _g_log_abort.cold (libglib-2.0.so.0 + 0x240ee)
            #4  0x000070323930dd7a g_log_default_handler (libglib-2.0.so.0 + 0x6fd7a)
            #5  0x000070323930e026 g_logv (libglib-2.0.so.0 + 0x70026)
            #6  0x000070323930e3bf g_log (libglib-2.0.so.0 + 0x703bf)
            #7  0x000070323491a095 g_settings_set_property (libgio-2.0.so.0 + 0x11a095)
            #8  0x00007032362a2568 object_set_property (libgobject-2.0.so.0 + 0x1d568)
            #9  0x00007032362a50e8 g_object_new_internal.part.0 (libgobject-2.0.so.0 + 0x200e8)
            #10 0x00007032362a72bb g_object_new_valist (libgobject-2.0.so.0 + 0x222bb)
            #11 0x00007032362a766b g_object_new (libgobject-2.0.so.0 + 0x2266b)
            #12 0x00007032313acbfc _gtk_file_chooser_get_settings_for_widget (libgtk-3.so.0 + 0x1acbfc)
            #13 0x00007032313ae950 gtk_file_chooser_widget_get_default_size (libgtk-3.so.0 + 0x1ae950)
            #14 0x00007032313a7a69 file_chooser_widget_default_size_changed (libgtk-3.so.0 + 0x1a7a69)
            #15 0x000070323629d1bc g_closure_invoke (libgobject-2.0.so.0 + 0x181bc)
            #16 0x00007032362b314a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
            #17 0x00007032362b4bcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
            #18 0x00007032362bab05 g_signal_emit_by_name (libgobject-2.0.so.0 + 0x35b05)
            #19 0x00007032362a2568 object_set_property (libgobject-2.0.so.0 + 0x1d568)
            #20 0x00007032362a77f2 g_object_setv (libgobject-2.0.so.0 + 0x227f2)
            #21 0x00007032362a8b3d g_object_set_property (libgobject-2.0.so.0 + 0x23b3d)
            #22 0x00007032362a2568 object_set_property (libgobject-2.0.so.0 + 0x1d568)
            #23 0x00007032362a7c8d g_object_set_valist (libgobject-2.0.so.0 + 0x22c8d)
            #24 0x00007032362a89b7 g_object_set (libgobject-2.0.so.0 + 0x239b7)
            #25 0x0000703231b58387 _ZNK10QGtk3Theme26createPlatformDialogHelperEN14QPlatformTheme10DialogTypeE (libqgtk3.so + 0x17387)
            #26 0x000070323ac6fa98 _ZNK14QDialogPrivate14platformHelperEv (libQt6Widgets.so.6 + 0x46fa98)
            #27 0x000070323ac8c267 _ZN18QFileDialogPrivate4initERK15QFileDialogArgs (libQt6Widgets.so.6 + 0x48c267)
            #28 0x000070323ac8ced1 _ZN11QFileDialogC1ERK15QFileDialogArgs (libQt6Widgets.so.6 + 0x48ced1)
            #29 0x000070323ac8e191 _ZN11QFileDialog23getExistingDirectoryUrlEP7QWidgetRK7QStringRK4QUrl6QFlagsINS_6OptionEERK5QListIS2_E (libQt6Widgets.so.6 + 0x48e191)
            #30 0x000070323ac8e4c1 _ZN11QFileDialog20getExistingDirectoryEP7QWidgetRK7QStringS4_6QFlagsINS_6OptionEE (libQt6Widgets.so.6 + 0x48e4c1)
            #31 0x000070323b54c92f meth_QFileDialog_getExistingDirectory (QtWidgets.abi3.so + 0x34c92f)
            #32 0x000070323c38e616 cfunction_call (libpython3.13.so.1.0 + 0x18e616)
            #33 0x000070323c387ac2 _PyObject_MakeTpCall (libpython3.13.so.1.0 + 0x187ac2)
            #34 0x000070323c5da81b _PyEval_EvalFrameDefault (libpython3.13.so.1.0 + 0x3da81b)
            #35 0x000070323c4733fe method_vectorcall (libpython3.13.so.1.0 + 0x2733fe)
            #36 0x0000703235e6bf86 _ZNK8PyQtSlot4callEP7_objectS1_ (QtCore.abi3.so + 0x26bf86)
            #37 0x0000703235e6c440 _ZNK8PyQtSlot6invokeEPPvP7_objectS0_b (QtCore.abi3.so + 0x26c440)
            #38 0x0000703235e6c740 _ZN13PyQtSlotProxy7unislotEPPv (QtCore.abi3.so + 0x26c740)
            #39 0x0000703235e6ddb6 _ZN13PyQtSlotProxy11qt_metacallEN11QMetaObject4CallEiPPv (QtCore.abi3.so + 0x26ddb6)
            #40 0x000070323962f9b8 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22f9b8)
            #41 0x000070323a2e36fa _ZN7QAction9triggeredEb (libQt6Gui.so.6 + 0x6e36fa)
            #42 0x000070323a2e6a72 _ZN7QAction8activateENS_11ActionEventE (libQt6Gui.so.6 + 0x6e6a72)
            #43 0x000070323abc417c _ZN12QMenuPrivate19activateCausedStackERK5QListI8QPointerI7QWidgetEEP7QActionNS7_11ActionEventEb (libQt6Widgets.so.6 + 0x3c417c)
            #44 0x000070323abcd560 _ZN12QMenuPrivate14activateActionEP7QActionNS0_11ActionEventEb (libQt6Widgets.so.6 + 0x3cd560)
            #45 0x000070323b46041b _ZN8sipQMenu17mouseReleaseEventEP11QMouseEvent (QtWidgets.abi3.so + 0x26041b)
            #46 0x000070323aa17a58 _ZN7QWidget5eventEP6QEvent (libQt6Widgets.so.6 + 0x217a58)
            #47 0x000070323b45f8fb _ZN8sipQMenu5eventEP6QEvent (QtWidgets.abi3.so + 0x25f8fb)
            #48 0x000070323a9a8d2f _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a8d2f)
            #49 0x000070323a9b3d1b _ZN12QApplication6notifyEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1b3d1b)
            #50 0x000070323b5b69ae _ZN15sipQApplication6notifyEP7QObjectP6QEvent (QtWidgets.abi3.so + 0x3b69ae)
            #51 0x00007032395bb828 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bb828)
            #52 0x000070323a9b24d9 _ZN19QApplicationPrivate14sendMouseEventEP7QWidgetP11QMouseEventS1_S1_PS1_R8QPointerIS0_Ebb (libQt6Widgets.so.6 + 0x1b24d9)
            #53 0x000070323aa2d130 _ZN13QWidgetWindow16handleMouseEventEP11QMouseEvent (libQt6Widgets.so.6 + 0x22d130)
            #54 0x000070323aa2f8c3 _ZN13QWidgetWindow5eventEP6QEvent (libQt6Widgets.so.6 + 0x22f8c3)
            #55 0x000070323a9a8d2f _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a8d2f)
            #56 0x000070323b5b69ae _ZN15sipQApplication6notifyEP7QObjectP6QEvent (QtWidgets.abi3.so + 0x3b69ae)
            #57 0x00007032395bb828 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bb828)
            #58 0x0000703239e16b3b _ZN22QGuiApplicationPrivate17processMouseEventEPN29QWindowSystemInterfacePrivate10MouseEventE (libQt6Gui.so.6 + 0x216b3b)
            #59 0x0000703239e87e14 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Gui.so.6 + 0x287e14)
            #60 0x000070323a428ba4 _ZL23userEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Gui.so.6 + 0x828ba4)
            #61 0x0000703239300c4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
            #62 0x0000703239304218 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66218)
            #63 0x0000703239304adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)

<snip>

opensnitchd[1713]: [2026-06-14 05:56:39]  ERR  getting notifications: rpc error: code = Unavailable desc = transport is closing <nil>
systemd[2891]: opensnitch-ui.service: Main process exited, code=dumped, status=6/ABRT
systemd[2891]: opensnitch-ui.service: Failed with result 'core-dump'.
systemd[2891]: opensnitch-ui.service: Consumed 2.817s CPU time over 12.667s wall clock time, 307.4M memory peak.
opensnitchd[1713]: [2026-06-14 05:56:40]  ERR  Connection to the UI service lost.
```
### Stack trace (main thread, abbreviated)
```
#0  abort                                       (libc)
#3  _g_log_abort                                (libglib-2.0)
#4  g_log_default_handler                       (libglib-2.0)
#6  g_log                                       (libglib-2.0)
#7  g_settings_set_property                     (libgio-2.0)
#8  object_set_property                         (libgobject-2.0)
#9  g_object_new_internal                       (libgobject-2.0)
#12 _gtk_file_chooser_get_settings_for_widget   (libgtk-3)
#13 gtk_file_chooser_widget_get_default_size    (libgtk-3)
#25 QGtk3Theme::createPlatformDialogHelper      (libqgtk3)
#27 QFileDialogPrivate::init                    (libQt6Widgets)
#29 QFileDialog::getExistingDirectoryUrl        (libQt6Widgets)
#30 QFileDialog::getExistingDirectory           (libQt6Widgets)
#31 meth_QFileDialog_getExistingDirectory       (QtWidgets PyQt6 binding)
```
### Additional context

Qt selects the GTK3 native file dialog when `QT_QPA_PLATFORMTHEME=gtk3` is set, which the desktop environment injects into session-launched applications but not into terminals. The GTK3 file chooser widget requires the GSettings schema `org.gtk.Settings.FileChooser` at runtime. On NixOS, GSettings schemas are not on the default search path, so the schema is absent, `g_settings_set_property` hits a GLib critical assertion, and calls `abort()`.

~I _had_ though I had a work around, but it is not correct.~ Resolved this, and now a consistent work-around (was interacting with home-manager:

> I am able to work around the issue with the following modification to my flake.nix.
>
> ```diff
>  modules = [
>    { nixpkgs.overlays = [ (final: prev: {
> +   opensnitch-ui = prev.opensnitch-ui.overrideAttrs (old: {
> +     makeWrapperArgs = old.makeWrapperArgs ++ [
> +       "--prefix" "GSETTINGS_SCHEMA_DIR" ":"
> +       "${prev.gtk3}/share/gsettings-schemas/${prev.gtk3.name}/glib-2.0/schemas"
> +     ];
> +   });
> ```
Some of the analysis in this issue was performed with the help of an LLM.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@onny @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531565
