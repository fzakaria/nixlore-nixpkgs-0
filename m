From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add missing qtimageformats dependency
Date: Sun, 31 May 2026 19:03:32 +0000
Message-ID: <526323.c4587743158@nixpkgs.nixlore.dev>
In-Reply-To: <526323@nixpkgs.nixlore.dev>
References: <526323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526323#issuecomment-4587743158
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't run kdenlive on my system **with** **or without** this PR. It fails on 

```
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
::::: SHOWING WELCOME!!!!!!
:::::::::: CREATING SPLASH SCREEN SPLASH
QQmlApplicationEngine failed to load component
qrc:/qt/qml/org/kde/kdenlive/Splash.qml:250:21: Type Button unavailable
qrc:/qt/qml/org/kde/desktop/Button.qml:11:1: module "org.kde.kirigami" version 2.20 cannot be imported because:
Cannot load library /nix/store/ggx6amsqq68kxzcgpncl3bblqwxv7kgq-kirigami-6.26.0/lib/qt-6/qml/org/kde/kirigami/controls/libKirigamiControlsplugin.so: /nix/store/ggx6amsqq68kxzcgpncl3bblqwxv7kgq-kirigami-6.26.0/lib/qt-6/qml/org/kde/kirigami/controls/libKirigamiControlsplugin.so: undefined symbol: _ZN8Kirigami8Platform13StyleSelector21componentUrlForModuleERK7QStringS4_
fish: Job 1, './result/bin/kdenlive' terminated by signal SIGSEGV (Address boundary error)
```

I tried to unset `QT_PLUGIN_PATH` and `QML2_IMPORT_PATH` which I suspect might cause the issue with following patch, but it didn't help.

```diff
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index 27254835306b..368cd8457419 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -61,6 +61,12 @@ mkKdeDerivation {
     "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
   ];

+  postFixup = ''
+    wrapProgram $out/bin/kdenlive \
+      --unset QT_PLUGIN_PATH \
+      --unset QML2_IMPORT_PATH
+  '';
+
   meta = {
     teams = with lib.teams; [
       qt-kde
```
