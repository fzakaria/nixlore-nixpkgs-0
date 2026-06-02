From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: crash on startup
Date: Tue, 02 Jun 2026 18:49:47 +0000
Message-ID: <526825.c4606009620@nixpkgs.nixlore.dev>
In-Reply-To: <526825@nixpkgs.nixlore.dev>
References: <526825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526825#issuecomment-4606009620
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very peculiar, the `nixosTests.musescore` test passes on branch `master`, but this issue is pretty consistent ever since 1840314347a5 which landed in branch master in https://github.com/NixOS/nixpkgs/pull/507470 .

For reference, here's the backtrace:
```
#0  0x00007ffff3978785 in QQuickScrollBarPrivate::setPosition(double, bool) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6QuickTemplates2.so.6
#1  0x00007ffff397aca3 in QQuickScrollBarAttachedPrivate::initVertical() () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6QuickTemplates2.so.6
#2  0x00007ffff397b5ae in QQuickScrollBarAttached::setVertical(QQuickScrollBar*) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6QuickTemplates2.so.6
#3  0x00007ffff5357af1 in QQmlPropertyData::writeProperty(QObject*, void*, QFlags<QQmlPropertyData::WriteFlag>) const [clone .isra.0] ()
   from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#4  0x00007ffff5360fee in QObjectPointerBinding::write(QV4::Value const&, bool, QFlags<QQmlPropertyData::WriteFlag>) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#5  0x00007ffff5358459 in QQmlBinding::doUpdate(QQmlJavaScriptExpression::DeleteWatcher const&, QFlags<QQmlPropertyData::WriteFlag>, QV4::Scope&) ()
   from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#6  0x00007ffff535c3f8 in QQmlBinding::update(QFlags<QQmlPropertyData::WriteFlag>) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#7  0x00007ffff540fe17 in QQmlObjectCreator::finalize(QQmlInstantiationInterrupt&) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#8  0x00007ffff53d29bc in QQmlIncubatorPrivate::incubate(QQmlInstantiationInterrupt&) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#9  0x00007ffff53d379f in QQmlEnginePrivate::incubate(QQmlIncubator&, QQmlRefPointer<QQmlContextData> const&) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#10 0x00007ffff537c215 in QQmlComponent::create(QQmlIncubator&, QQmlContext*, QQmlContext*) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#11 0x00007ffff6667fda in QQuickLoaderPrivate::_q_sourceLoaded() () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Quick.so.6
#12 0x00007ffff541027d in QQmlObjectCreator::finalize(QQmlInstantiationInterrupt&) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#13 0x00007ffff537bbe5 in QQmlComponentPrivate::complete(QQmlEnginePrivate*, QQmlComponentPrivate::ConstructionState*) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#14 0x00007ffff53826c3 in QQmlComponentPrivate::completeCreate() () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#15 0x00007ffff5383354 in QQmlComponentPrivate::createWithProperties(QObject*, QMap<QString, QVariant> const&, QQmlContext*, QQmlComponentPrivate::CreateBehavior, bool) ()
   from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#16 0x00007ffff53836d0 in QQmlComponent::create(QQmlContext*) () from /nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/libQt6Qml.so.6
#17 0x00005555562e99ec in mu::app::GuiApp::setupNewContext() ()
#18 0x0000555555ef6b4d in main ()
```
The upstream issue documenting this is:

- https://github.com/musescore/MuseScore/issues/33015

I tried to use:
```patch
commit d7b7b9f6f17c34d7a24eabf07b267f9ccabf1f6c
Author: Doron Behar <doron.behar@gmail.com>
Date:   Tue Jun 2 17:43:52 2026 +0300

    musescore: fix qtdeclarative crash
    
    See https://github.com/musescore/MuseScore/issues/33015
    
    Fixes https://github.com/NixOS/nixpkgs/issues/526825

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 2f1cbca3f7d3..8978409b4f34 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 
   # nativeBuildInputs
   cmake,
@@ -33,6 +34,29 @@
   nixosTests,
 }:
 
+let
+  kdePackages' = kdePackages.overrideScope(self: super: {
+    # Fix for: https://github.com/NixOS/nixpkgs/issues/526825
+    # reported upstream at: https://github.com/musescore/MuseScore/issues/33015
+    qtdeclarative = super.qtdeclarative.overrideAttrs(new: old: {
+      patches = old.patches ++ [
+        (fetchpatch {
+          url = "https://github.com/qt/qtdeclarative/commit/9d4d376726a6ce15c429128dc65b927e411e40da.patch";
+          hash = "sha256-XhfliF5wZuN4/E55f8hfipIRjxBe9V7vL1cgn5p4xqA=";
+        })
+      ];
+    });
+    qtscxml = super.qtscxml.override {
+      inherit (self) qtdeclarative;
+    };
+    qtwayland = super.qtwayland.override {
+      inherit (self) qtdeclarative;
+    };
+    qt5compat = super.qt5compat.override {
+      inherit (self) qtdeclarative;
+    };
+  });
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "musescore";
   version = "4.7.2";
@@ -94,8 +118,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    kdePackages.qttools
-    kdePackages.wrapQtAppsHook
+    kdePackages'.qttools
+    kdePackages'.wrapQtAppsHook
     ninja
     pkg-config
   ]
@@ -108,12 +132,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     flac
     freetype
-    kdePackages.qt5compat
-    kdePackages.qtbase
-    kdePackages.qtdeclarative
-    kdePackages.qtnetworkauth
-    kdePackages.qtscxml
-    kdePackages.qtsvg
+    kdePackages'.qt5compat
+    kdePackages'.qtbase
+    kdePackages'.qtdeclarative
+    kdePackages'.qtnetworkauth
+    kdePackages'.qtscxml
+    kdePackages'.qtsvg
     lame
     libjack2
     libogg
@@ -130,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-    kdePackages.qtwayland
+    kdePackages'.qtwayland
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
```
And it didn't work... So I'm not sure how to further help besides recommending to use Nixpkgs revision 0b6942cecb98, which is the last commit before https://github.com/NixOS/nixpkgs/pull/507470 landed. As for a real solution that won't involve overlays, I think our best hope is to wait for https://github.com/NixOS/nixpkgs/pull/523329 to reach branch `master` and then apply the above overlay. If that won't work, we can wait for Qt 6.11.2 to be released.
