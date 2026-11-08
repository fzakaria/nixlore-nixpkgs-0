From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: fix Qt plugin path lookup
Date: Sun, 08 Nov 2026 11:13:04 +0000
Message-ID: <584621.c6720769239@nixpkgs.nixlore.dev>
In-Reply-To: <584621@nixpkgs.nixlore.dev>
References: <584621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584621#issuecomment-6720769239
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @rachalaraj, thanks for picking this up.

I tested a2ad5f4 on the setup from #578982 (Plasma 6.6.6 / Qt 6.11.2 from nixos-26.05, with `brave` and `brave-origin` 1.99.55 on Qt 6.12.0).

The crash fix works, and in my tests the `QT_PLUGIN_PATH` prefix for `qt6.qtbase` is all it needs. The other additions grow the x86_64-linux closure by 697.9 MiB. :( With the PR as it stands, the bundled Plasma theme plugin doesn't load on this setup, though the bundled Breeze style does.

### Closure size (real x86_64-linux builds of 1.99.55)

| Variant | Closure | Paths |
|---|---|---|
| Unpatched | 1690.5 MiB | 379 |
| Only the `qt6.qtbase` line | 1690.5 MiB | 379 |
| This PR | 2388.4 MiB (**+697.9 MiB, +41%**) | 469 (+90) |
| Suggested patch, default | 1690.5 MiB | 379 |
| Suggested patch, `plasmaSupport = true` | 2388.4 MiB | 469 |

Anyone who already has those exact store paths would download less. On Qt 6.12, `libqwayland.so` and `libxdg-shell.so` are in `qtbase`. The plugin directory of `qtwayland` adds the ivi and qt shells, an Adwaita decoration and compositor plugins, and none of them were needed in these xdg-shell tests.

### Behaviour (real KWin Wayland session, temporary profile)

| Variant | Starts? | Plasma theme plugin |
|---|---|---|
| Unpatched | No, SIGABRT | not reached |
| Only the `qt6.qtbase` line | Yes | not loaded |
| This PR | Yes | **fails to load** |
| Suggested patch, default | Yes | not loaded |
| Suggested patch, `plasmaSupport = true` | Yes | loads |

The `brave-origin` builds gave the same results (the PR build and the suggested patch's default build were tested in headless sway). With 1.99.55 rebuilt on 26.05's Qt 6.11.2, Qt 6.12 plugins on `QT_PLUGIN_PATH` and system plugins removed from `PATH`, it started with or without the fix, and the 6.12 plugins were not loaded.

### Why the plugin fails

```text
KDEPlasmaPlatformTheme6.so: gcc-15.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.35' not found (required by kcodecs-6.31.0/lib/libKF6Codecs.so.6)
```

`LD_DEBUG=files` shows the system's Mesa 26.1.8 from 26.05 pulling in its gcc-15.3 libstdc++ first. The KDE libraries from unstable need gcc-16's. `google-chrome` and `microsoft-edge` have `gcc-unwrapped.lib` in their `deps`, and Brave doesn't.

@jys1670, to answer your question: on my 26.05-based session, the bundled plugin fails to load for this reason, but the bundled Breeze does load, and that's enough for the "Use QT" colours to follow Plasma. With gcc-16's libstdc++ on the library path the plugin loads too, and the UI font changes as well. With the plugin loaded, Brave tries my session's custom style (Darkly), which fails to load, so it still uses the bundled Breeze.

### What is lost without the plugins

With Brave's default appearance, a screenshot of the window is pixel-identical between the qtbase-only build and this PR. Beyond that I only compared "Use QT", not file dialogs or icons. The screenshots are from headless sway with `--disable-gpu`. On a mismatched session:

- **qtbase only:** the toolbar follows the Plasma colours, but the tab strip falls back to a blue gradient.
- **This PR:** the toolbar and tab strip both follow Plasma, because Breeze loads.
- **Suggested patch with `plasmaSupport = true`:** the same colours as this PR, and the UI font changes because the Plasma plugin loads.

So the suggested default does give up the Breeze tab strip for "Use QT" users on a mismatched session. Breeze alone accounts for +696.6 MiB of the increase, though, so keeping it by default wouldn't save meaningful space.

In a simulated same-version session (Qt 6.12 plugin directories, with gcc-16's libstdc++ first on the library path), the qtbase-only build loaded the session's Plasma and Breeze plugins with nothing bundled, and its "Use QT" colours matched the `plasmaSupport` build.

In headless sway with `XDG_CURRENT_DESKTOP=GNOME`, no Qt plugins were loaded at all, so non-KDE users would likely get no benefit from the larger closure.

### Suggested change

Keep the `QT_PLUGIN_PATH` prefix for `qt6.qtbase` unconditional, since it adds nothing to the closure and is what stops the crash. Put the Plasma and Breeze paths behind `plasmaSupport`, the option name `google-chrome` and `microsoft-edge` use, and add the missing libstdc++. Unlike those packages, this drops `qtwayland` and its QML path:

```diff
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -79,6 +79,10 @@
   makeWrapper,
   # command line arguments which are always set e.g "--disable-gpu"
   commandLineArgs ? "",
+
+  # Bundle the Plasma platform theme and Breeze style so "Use QT" appearance
+  # follows Plasma even when the session uses a different Qt version.
+  plasmaSupport ? false,
   # Necessary for USB audio devices.
   pulseSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
@@ -164,12 +168,12 @@
     libkrb5
     vulkan-loader # Chromium and Dawn dlopen libvulkan.so.1 by name.
     qt6.qtbase
-    qt6.qtwayland
-    kdePackages.plasma-integration
-    kdePackages.breeze
   ]
   ++ optional pulseSupport libpulseaudio
-  ++ optional libvaSupport libva;
+  ++ optional libvaSupport libva
+  # KDE libraries need the libstdc++ they were built with, ahead of any older
+  # copy pulled in first by the system graphics driver.
+  ++ optional plasmaSupport stdenv.cc.cc.lib;
 
   rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
   binpath = makeBinPath deps;
@@ -311,10 +315,10 @@
       # session (e.g. Plasma from an older release) cannot make Qt load
       # incompatible platform or shell-integration plugins and abort.
       --prefix QT_PLUGIN_PATH : ${qt6.qtbase}/lib/qt-6/plugins
-      --prefix QT_PLUGIN_PATH : ${qt6.qtwayland}/lib/qt-6/plugins
-      --prefix QT_PLUGIN_PATH : ${kdePackages.plasma-integration}/lib/qt-6/plugins
-      --prefix QT_PLUGIN_PATH : ${kdePackages.breeze}/lib/qt-6/plugins
-      --prefix NIXPKGS_QT6_QML_IMPORT_PATH : ${qt6.qtwayland}/lib/qt-6/qml
+      ${optionalString plasmaSupport ''
+        --prefix QT_PLUGIN_PATH : ${kdePackages.plasma-integration}/lib/qt-6/plugins
+        --prefix QT_PLUGIN_PATH : ${kdePackages.breeze}/lib/qt-6/plugins
+      ''}
       ${optionalString (enableFeatures != [ ]) ''
         --add-flags "--enable-features=${strings.concatStringsSep "," enableFeatures}\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+,WaylandWindowDecorations --enable-wayland-ime=true}}"
       ''}
```

It builds for `brave` and `brave-origin` on x86_64-linux with `plasmaSupport` on and off, passes `nixfmt`, and evaluates for aarch64-linux and aarch64-darwin with the option on and off. `qtwayland` wasn't needed in any of these tests, so I left it out, though Breeze still pulls it into the closure with the option on. With the option on, that libstdc++ is on Brave's `LD_LIBRARY_PATH` for the whole process and its children, and I've only run short startup tests with it.

The same trim may make sense for the backport, #584626, but I haven't tested that branch. In the older-Qt test above, newer Qt plugins didn't crash Brave, so the backport may matter less than it looks.

Not tested: a genuine same-channel system (simulated as above, since my Mesa is from 26.05), aarch64 at runtime, and the backport branch itself.

Disclosure, per the automation/AI policy: I used Claude (Anthropic's Claude Opus 5.5, through Claude Code) to run these builds and tests and to draft this comment. I reviewed the results and the comment before posting.
