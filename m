From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Sat, 07 Feb 2026 19:58:46 +0000
Message-ID: <486900.c3865194487@nixpkgs.nixlore.dev>
In-Reply-To: <486900@nixpkgs.nixlore.dev>
References: <486900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900#issuecomment-3865194487
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the nixosTest, I'm now able to reproduce it in the VM. But your suggested patch of using `QGuiApplication::setDesktopFileName` *still* logs the warning for me :confounded:
adding a `qDebug()` like
```patch
diff --git a/gui/init.cpp b/gui/init.cpp
index 1647b050db0efe76028000939a7ca8e4047116b7..143f60179339a2bfa73d396d2fd3761851549e43 100644
--- a/gui/init.cpp
+++ b/gui/init.cpp
@@ -304,6 +304,11 @@ int otr_main(int argc, char** argv, std::function<std::unique_ptr<QWidget>()> co
     enable_x11_threads();
 #endif
 
+#ifdef Q_OS_LINUX
+    QGuiApplication::setDesktopFileName("opentrack");
+    qDebug() << "just set the desktopfilename!";
+#endif
+
     QApplication app(argc, argv);
 
 #ifdef _WIN32
```
shows that it takes quite a while for the warning to show, at least on my machine:
```console
$ nix log ./result | grep opentrack
machine # [    8.458484] systemd[946]: Starting opentrack...
machine # [   13.493246] systemd[946]: Started opentrack.
machine # [   13.668575] opentrack[1116]: just set the desktopfilename!
subtest: Wait for opentrack, make screenshot, check for warning
machine # [   27.645662] opentrack[1116]: WARN Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated)
machine: making screenshot /nix/store/hhr73p4yxlk695dsrpw5bd0h67y4hjp2-vm-test-run-opentrack-warning/screenshot.png
machine: (finished: making screenshot /nix/store/hhr73p4yxlk695dsrpw5bd0h67y4hjp2-vm-test-run-opentrack-warning/screenshot.png, in 0.06 seconds)
machine: must succeed: su - alice -c 'DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus journalctl --user -u opentrack | grep 'Connection already associated with an application ID''
machine: (finished: must succeed: su - alice -c 'DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus journalctl --user -u opentrack | grep 'Connection already associated with an applicatio)
Feb 07 18:39:11 machine opentrack[1116]: WARN Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated )
```
I don't know why I'm not getting the warning on my main machine with opentrack, but I do see it for `jellyfin-desktop --log-level warn`, obs-studio's `obs`, and `easyeffects`.

Searching for this warning on GitHub leads to a few interesting discussions/approaches e.g. https://github.com/Akaflieg-Freiburg/enroute/commit/accea9662caebc1c87393048e17f855944542718
