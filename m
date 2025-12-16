From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Tue, 16 Dec 2025 14:32:59 +0000
Message-ID: <469503.c3660862498@nixpkgs.nixlore.dev>
In-Reply-To: <469503@nixpkgs.nixlore.dev>
References: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503#issuecomment-3660862498
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are theoretical alternatives to [#271037](https://github.com/NixOS/nixpkgs/pull/271037) though:

Or, just reducing the number of affected users:
```
diff --git a/src/gui/platform/unix/qgenericunixtheme.cpp b/src/gui/platform/unix/qgenericunixtheme.cpp
index b5af0f9fee6..dc683b5a24a 100644
--- a/src/gui/platform/unix/qgenericunixtheme.cpp
+++ b/src/gui/platform/unix/qgenericunixtheme.cpp
@@ -168,6 +168,7 @@ QStringList QGenericUnixTheme::themeNames()
             } else
 #endif
            if (gtkBasedEnvironments.contains(desktopName)) {
+                result.push_back(QStringLiteral("xdgdesktopportal"));
                 // prefer the GTK3 theme implementation with native dialogs etc.
                 result.push_back(QStringLiteral("gtk3"));
                 // fallback to the generic Gnome theme if loading the GTK3 theme fails
```
That will make Qt use the portal dialog, falling back to gtk3 automatically for everything else thanks to the QXdgDesktopTheme code. If modules for all the following DEs have xdg-desktop-portal configured properly, that will reduce the problem only to those setting `QT_QPA_PLATFORMTHEME=gtk3` explicitly:
```
        gtkBasedEnvironments << "GNOME"
                             << "X-CINNAMON"
                             << "PANTHEON"
                             << "UNITY"
                             << "MATE"
                             << "XFCE"
                             << "LXDE";
```
