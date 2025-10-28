From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wallpaper-engine-plugin
Date: Tue, 28 Oct 2025 08:42:06 +0000
Message-ID: <455497.c3455215934@nixpkgs.nixlore.dev>
In-Reply-To: <455497@nixpkgs.nixlore.dev>
References: <455497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455497#issuecomment-3455215934
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get this building. There were a couple of issues with this one, the upgrade to CMake 4, and QT 6.10, took awhile to figure out especially as this project is seemingly abandoned.
I had to overlay the build args to make gcc less strict so that it would treat stringop-overflow as a warning instead of error:
```nix
final: prev: {
  kdePackages = prev.kdePackages // {
    wallpaper-engine-plugin = prev.kdePackages.wallpaper-engine-plugin.overrideAttrs (oldAttrs: {
      cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
        "-DCMAKE_CXX_FLAGS=-Wno-error=stringop-overflow"
      ];
    });
  };
}
```
Then had to make a patch (with the help of some AI assitance as I am unfamiliar with C++ and QT, thank gods I knew what the exact issue was, this would have been a nightmare otherwise) to remove deprecated library calls to allow the build to progress through to the end.
```patch
--- a/src/backend_mpv/MpvBackend.cpp
+++ b/src/backend_mpv/MpvBackend.cpp
@@ -37,7 +37,9 @@
 #    include <QX11Info> // IWYU pragma: keep
 #endif
 //#endif
+#if (QT_VERSION < QT_VERSION_CHECK(6, 10, 0))
 #    include <qpa/qplatformnativeinterface.h> // IWYU pragma: keep
+#endif
 #endif
 
 Q_LOGGING_CATEGORY(wekdeMpv, "wekde.mpv")
@@ -85,8 +87,13 @@ int CreateMpvContex(mpv_handle* mpv, mpv_render_context** mpv_gl) {
     if (QGuiApplication::platformName().contains("xcb")) {
         params[2].type = MPV_RENDER_PARAM_X11_DISPLAY;
 #if (QT_VERSION >= QT_VERSION_CHECK(6, 0, 0))
-        // TODO: QGuiApplication::nativeInterface<QNativeInterface::QX11Application>()::display();
-        // same for wayland
+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
+        if (auto x11App = qApp->nativeInterface<QNativeInterface::QX11Application>()) {
+            params[2].data = x11App->display();
+        }
+#else
+        // Fallback for Qt 6.0-6.9
         auto* native   = QGuiApplication::platformNativeInterface();
         params[2].data = native->nativeResourceForWindow("display", nullptr);
+#endif
 #else
@@ -95,6 +102,12 @@ int CreateMpvContex(mpv_handle* mpv, mpv_render_context** mpv_gl) {
     }
     if (QGuiApplication::platformName().contains("wayland")) {
         params[2].type = MPV_RENDER_PARAM_WL_DISPLAY;
+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
+        if (auto waylandApp = qApp->nativeInterface<QNativeInterface::QWaylandApplication>()) {
+            params[2].data = waylandApp->display();
+        }
+#else
         auto* native   = QGuiApplication::platformNativeInterface();
         params[2].data = native->nativeResourceForWindow("display", nullptr);
+#endif
     }
 #endif
```
Now I can't actually get KDE Plasma 6.5 to function on my system, no idea whats going on, but it just will not work for me so I have no idea if the plugin even still works, but it builds now

Final overlay:
```nix
final: prev: {
  kdePackages = prev.kdePackages // {
    wallpaper-engine-plugin = prev.kdePackages.wallpaper-engine-plugin.overrideAttrs (oldAttrs: {
      # Apply Qt 6.10 compatibility patch
      patches = (oldAttrs.patches or [ ]) ++ [
        ./qt-6.10-fix.patch
      ];

      cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
        "-DCMAKE_CXX_FLAGS=-Wno-error=stringop-overflow"
      ];
    });
  };
}
```
I'll take a look at submitting a PR for this package with the patch included cause I 100% doubt this will ever be included upstream, this project may be in a state of eternal patching unless an alternative pops up :/
