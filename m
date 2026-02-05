From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Thu, 05 Feb 2026 18:55:47 +0000
Message-ID: <486900.c3855571240@nixpkgs.nixlore.dev>
In-Reply-To: <486900@nixpkgs.nixlore.dev>
References: <486900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900#issuecomment-3855571240
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this only happens on NixOS because of the `.opentrack-wrapped` wrapper stuff, Qt uses `/proc/self/exe` when not explicitly setting an appid, which is the wrapped binary name instead of `opentrack`. I installed opentrack on Fedora Gnome and the upstream code sets `xdg_toplevel#39.set_app_id("opentrack")` just fine without patches there.

You're right, this is not an upstream issue. Even simply disabling the Qt wrapper (by not calling `wrapQtApp`) makes opentrack set the app ID correctly. (But since we need to wrap, this is of course not an option.)

> The reason you get the warning is running the app with `nix run` or `nix-build ... && ./result/bin/opentrack`, when its added to `environment.systemPackages`, Qt will be able to find the desktop entry file in `$XDG_DATA_DIRS`.

Hmm, this doesn't sound right. The wrapper already prefixes `XDG_DATA_DIRS` with `$out/share`. Plus, even when adding the package to `environment.systemPackages`, opentrack still shows that warning (at least for me).

After taking a closer look at the dbus messages, here's what I think is going on: Constructing the `QApplication` instance seems to make multiple portal method calls, which would be portal method calls _before_ the call to `org.freedesktop.host.portal.Registry.Register`. But registering must be done before any other portal method call, as stated in the [`org.freedesktop.host.portal.Registry.Register` documentation](https://flatpak.github.io/xdg-desktop-portal/docs/doc-org.freedesktop.host.portal.Registry.html#org-freedesktop-host-portal-registry-register), otherwise an error is thrown (this is probably the warning we're seeing).

In fact, simply moving the `setDesktopFileName` call before `QApplication app(argc, argv);` avoids the warning and makes registering the first portal method call:
```patch
diff --git a/gui/init.cpp b/gui/init.cpp
index 1647b050..143f6017 100644
--- a/gui/init.cpp
+++ b/gui/init.cpp
@@ -304,6 +304,10 @@ int otr_main(int argc, char** argv, std::function<std::unique_ptr<QWidget>()> co
     enable_x11_threads();
 #endif
 
+#ifdef Q_OS_LINUX
+    QGuiApplication::setDesktopFileName("opentrack");
+#endif
+
     QApplication app(argc, argv);
 
 #ifdef _WIN32

```
