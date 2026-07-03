From: "Nomobyte" <Nomobyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: krita: krita crashes with "Segmentation fault (core dumped)" when copying a layer using the transform tool
Date: Fri, 03 Jul 2026 10:08:33 +0000
Message-ID: <538073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538073
X-GitHub-Login: Nomobyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Krita crashes due to a segmentation fault error when copying a layer using the transform tool.

### Steps to reproduce

[The keyboard method](https://krita-artists.org/t/krita-crashes-when-copying-a-layer-using-the-transform-tool/186103/11?u=nomobyte):
1. Create an empty document;
2. Draw a little circle;
3. Select the transform tool and the drawing should be selected automatically;
4. Copy the selection via Ctrl+C;
5. Paste a copy via Ctrl+V;
6. Try moving the copy immediately after creation using the transform tool.
7. Repeat 4-6 steps until Krita crashes.

[The GUI only method](https://krita-artists.org/t/krita-crashes-when-copying-a-layer-using-the-transform-tool/186103/12?u=nomobyte):
1. Create an empty document;
2. Draw a little circle;
3. Select the transform tool and the drawing should be selected automatically;
4. `Layer` -> `Copy Layer`;
5. `Layer` -> `Past Layer`;
6. Krita should crash immediately.

### Expected behaviour

Segmentation fault error must not occur and Krita must not crash.

### Screenshots

These are videos showing the crash of Krita.
1. [![The keyboard example](https://krita-artists.org/uploads/default/original/3X/1/3/1352f03c01924b6235ad3c8585fca3506cbcbd2f.png)](https://krita-artists.org/uploads/default/original/3X/d/8/d8e5f5728ff202229a56686caa00f46498580b4f.mp4)
2. [![The GUI only example](https://krita-artists.org/uploads/default/original/3X/f/1/f119de4f692ec92c7d54cac206548ab64aa2d4fe.png)](https://krita-artists.org/uploads/default/original/3X/5/d/5d53dca300015abc2a5761a2fc2ea3e8f4e1b3c0.mp4)

### Relevant log output
```console
Starting program: /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/bin/krita 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libthread_db.so.1".
process 2263 is executing new program: /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/bin/.krita-wrapped
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libthread_db.so.1".
⚠️ warning: File "/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libgobject-2.0.so.0.8800.1-gdb.py
line to your configuration file "/home/maid/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/maid/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
⚠️ warning: File "/nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0.8800.1-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib".
[New Thread 0x7fffec5e06c0 (LWP 2266)]
[New Thread 0x7fffeab916c0 (LWP 2267)]
[New Thread 0x7fffea3906c0 (LWP 2268)]
[New Thread 0x7fffe9a396c0 (LWP 2270)]
[New Thread 0x7fffe92386c0 (LWP 2272)]
[New Thread 0x7fffe8a376c0 (LWP 2273)]
[Thread 0x7fffec5e06c0 (LWP 2266) exited]
[New Thread 0x7fffec5e06c0 (LWP 2312)]
[Thread 0x7fffec5e06c0 (LWP 2312) exited]
[New Thread 0x7fffec5e06c0 (LWP 2313)]
[Thread 0x7fffec5e06c0 (LWP 2313) exited]
[New Thread 0x7fffec5e06c0 (LWP 2314)]
[Thread 0x7fffec5e06c0 (LWP 2314) exited]
[New Thread 0x7fffec5e06c0 (LWP 2315)]
[New Thread 0x7fffcb7ba6c0 (LWP 2316)]
[New Thread 0x7fffcafb96c0 (LWP 2317)]
[New Thread 0x7fffca7b86c0 (LWP 2318)]
[New Thread 0x7fffc9fb76c0 (LWP 2319)]
[New Thread 0x7fffc975f6c0 (LWP 2320)]
[New Thread 0x7fffc8f5e6c0 (LWP 2321)]
[New Thread 0x7fffaf1e96c0 (LWP 2322)]
[New Thread 0x7fffae9e86c0 (LWP 2323)]
[Thread 0x7fffaf1e96c0 (LWP 2322) exited]
[New Thread 0x7fffa3fff6c0 (LWP 2324)]
[New Thread 0x7fffa1ed96c0 (LWP 2327)]
[New Thread 0x7fffa16d86c0 (LWP 2328)]
[New Thread 0x7fffa0ed76c0 (LWP 2329)]
[New Thread 0x7fff93fff6c0 (LWP 2330)]
[New Thread 0x7fff937fe6c0 (LWP 2331)]
[New Thread 0x7fff92ffd6c0 (LWP 2332)]
[New Thread 0x7fff927fc6c0 (LWP 2333)]
[New Thread 0x7fff91ffb6c0 (LWP 2334)]
[New Thread 0x7fff917fa6c0 (LWP 2335)]
[New Thread 0x7fff90ff96c0 (LWP 2336)]
[New Thread 0x7fff73fff6c0 (LWP 2337)]
[New Thread 0x7fff737fe6c0 (LWP 2338)]
[New Thread 0x7fff61bfe6c0 (LWP 2339)]
[New Thread 0x7fff591ff6c0 (LWP 2340)]
[New Thread 0x7fff613fd6c0 (LWP 2341)]
[New Thread 0x7fff60bfc6c0 (LWP 2342)]
[New Thread 0x7fff5bfff6c0 (LWP 2343)]
[New Thread 0x7fff5b7fe6c0 (LWP 2344)]
[New Thread 0x7fff5affd6c0 (LWP 2345)]
[New Thread 0x7fff5a7fc6c0 (LWP 2346)]
[New Thread 0x7fff59ffb6c0 (LWP 2347)]

------------------------------------------------
                    TRUNCATED
------------------------------------------------

Thread 3 (Thread 0x7fffeab916c0 (LWP 2267) "QDBusConnection"):
#0  0x00007ffff22a6922 in __syscall_cancel_arch () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#1  0x00007ffff229a00c in __internal_syscall_cancel () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#2  0x00007ffff229a084 in __syscall_cancel () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#3  0x00007ffff2317d36 in ppoll () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#4  0x00007ffff248c308 in g_main_context_iterate_unlocked.isra () from /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0
#5  0x00007ffff248cadf in g_main_context_iteration () from /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0
#6  0x00007ffff2f12d0d in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#7  0x00007ffff2bc99ab in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#8  0x00007ffff2cfa375 in QThread::exec() () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#9  0x00007ffff075fbc1 in QDBusConnectionManager::run() () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6DBus.so.6
#10 0x00007ffff2db9188 in QThreadPrivate::start(void*) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#11 0x00007ffff229dd53 in start_thread () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6
#12 0x00007ffff232563c in __clone3 () from /nix/store/57iz36553175g3178pvxjij8z5rcsd4n-glibc-2.42-61/lib/libc.so.6

Thread 1 (Thread 0x7fffed89db80 (LWP 2263) ".krita-wrapped"):
#0  0x00007ffff26c3d10 in __dynamic_cast () from /nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib/libstdc++.so.6
#1  0x00007ffff77bf3ab in (anonymous namespace)::safeCopyNode(KisSharedPtr<KisNode>, bool) () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#2  0x00007ffff77c20af in KisMimeData::tryLoadInternalNodes(QMimeData const*, KisSharedPtr<KisImage>, KisShapeController*, bool&) () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#3  0x00007ffff77c446d in KisMimeData::loadNodesFast(QMimeData const*, KisSharedPtr<KisImage>, KisShapeController*, bool&) () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#4  0x00007ffff77c49b8 in KisMimeData::insertMimeLayers(QMimeData const*, KisSharedPtr<KisImage>, KisShapeController*, KisNodeDummy*, KisNodeDummy*, bool, KisNodeInsertionAdapter*, bool, QPointF, KisProcessingApplicator*) () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#5  0x00007ffff77c9885 in KisNodeManager::pasteLayersFromClipboard(bool, QPointF, KisProcessingApplicator*) () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#6  0x00007ffff7ad6741 in KisPasteActionFactory::run(QFlags<KisPasteActionFactory::Flag>, KisViewManager*) () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#7  0x00007ffff7855cef in KisSelectionManager::paste() () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#8  0x00007ffff2c2f87f in void doActivate<false>(QObject*, int, void**) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#9  0x00007ffff3ae36fa in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#10 0x00007ffff3ae6a72 in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#11 0x00007ffff3ae7ba2 in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#12 0x00007ffff43a8d2f in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Widgets.so.6
#13 0x00007ffff7b5f3e6 in KisApplication::notify(QObject*, QEvent*) () from /nix/store/gkvy23xwwywxsyvakjvbwxh4g40big82-krita-unwrapped-6.0.1/lib/libkritaui.so.21
#14 0x00007ffff2bbb828 in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#15 0x00007ffff3afbf2a in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#16 0x00007ffff3afcbbb in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#17 0x00007ffff368cdbc in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#18 0x00007ffff3611c7e in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#19 0x00007ffff3687e14 in ?? () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Gui.so.6
#20 0x00007fffeca06c76 in xcbSourceDispatch(_GSource*, int (*)(void*), void*) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/qt-6/plugins/platforms/../../../libQt6XcbQpa.so.6
#21 0x00007ffff2488c4b in g_main_context_dispatch_unlocked () from /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0
#22 0x00007ffff248c218 in g_main_context_iterate_unlocked.isra () from /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0
#23 0x00007ffff248cadf in g_main_context_iteration () from /nix/store/jlyahda14aya375lv7k9fsin2zk90nxz-glib-2.88.1/lib/libglib-2.0.so.0
#24 0x00007ffff2f12d0d in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#25 0x00007ffff2bc99ab in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#26 0x00007ffff2bc4d79 in QCoreApplication::exec() () from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/libQt6Core.so.6
#27 0x000055555555e12f in main ()
```
### Additional context

The crash happens on both the 26.05 (Yarara) and 26.11 (Zokor) NixOS versions. I can no longer reproduce the crash with a non-nix version of Krita (e.g. AppImage), so I suppose it is a nixpkgs bug.

This is a continuation of this [topic](https://krita-artists.org/t/krita-crashes-when-copying-a-layer-using-the-transform-tool/186103) on the Krita forum. You can read the discussion for more information.

P.S. [The backtrace log is on Pastebin](https://pastebin.com/qhKgVf3a). It is longer than the one shown earlier because I need to shorten it for GitHub. Note that the log mentions the `krita-unwrapped` package, but the same error occurs with the `krita` package as well.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11pre1024265.b5aa0fbd5389`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/chs5skwrmsdmhr6ysp6vhdz1rs9kpx1s-nixos/nixos`

### Notify maintainers

---

@sifmelcara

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538073
