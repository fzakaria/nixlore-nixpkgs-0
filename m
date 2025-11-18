From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotatogram-desktop: drop
Date: Tue, 18 Nov 2025 01:49:37 +0000
Message-ID: <462750.patch.1997b541215e@nixpkgs.nixlore.dev>
In-Reply-To: <462750@nixpkgs.nixlore.dev>
References: <462750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462750/commits/1997b541215ee82c9c6bc633f1e460712647385d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/kotatogram-desktop/default.nix   | 93 -------------------
 .../kotatogram-desktop/macos-qt5.patch        | 75 ---------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 -
 4 files changed, 1 insertion(+), 172 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-qt5.patch

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
deleted file mode 100644
index ca81dd98029d..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  libsForQt5,
-  yasm,
-  alsa-lib,
-  jemalloc,
-  libopus,
-  libpulseaudio,
-  withWebkit ? true,
-}:
-
-let
-  telegram-desktop = libsForQt5.callPackage ../telegram-desktop {
-    inherit stdenv;
-    # N/A on Qt5
-    kimageformats = null;
-  };
-  version = "1.4.9";
-  tg_owt = telegram-desktop.tg_owt.overrideAttrs (oldAttrs: {
-    version = "0-unstable-2024-06-15";
-
-    src = fetchFromGitHub {
-      owner = "desktop-app";
-      repo = "tg_owt";
-      rev = "c9cc4390ab951f2cbc103ff783a11f398b27660b";
-      hash = "sha256-FfWmSYaeryTDbsGJT3R7YK1oiyJcrR7YKKBOF+9PmpY=";
-      fetchSubmodules = true;
-    };
-
-    patches = [
-      (fetchpatch {
-        url = "https://webrtc.googlesource.com/src/+/e7d10047096880feb5e9846375f2da54aef91202%5E%21/?format=TEXT";
-        decode = "base64 -d";
-        stripLen = 1;
-        extraPrefix = "src/";
-        hash = "sha256-goxnuRRbwcdfIk1jFaKGiKCTCYn2saEj7En1Iyglzko=";
-      })
-    ];
-
-    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ yasm ];
-  });
-in
-telegram-desktop.override {
-  pname = "kotatogram-desktop";
-  inherit withWebkit;
-  unwrapped = (telegram-desktop.unwrapped.override { inherit tg_owt; }).overrideAttrs (old: {
-    pname = "kotatogram-desktop-unwrapped";
-    version = "${version}-unstable-2024-09-27";
-
-    src = fetchFromGitHub {
-      owner = "kotatogram";
-      repo = "kotatogram-desktop";
-      rev = "0581eb6219343b3cfcbb81124b372df1039b7568";
-      hash = "sha256-rvn8GZmHdMkVutLUe/LmUNIawlb9VgU3sYhPwZ2MWsI=";
-      fetchSubmodules = true;
-    };
-
-    patches = [
-      ./macos-qt5.patch
-      (fetchpatch {
-        url = "https://gitlab.com/mnauw/cppgir/-/commit/c8bb1c6017a6f7f2e47bd10543aea6b3ec69a966.patch";
-        stripLen = 1;
-        extraPrefix = "cmake/external/glib/cppgir/";
-        hash = "sha256-8B4h3BTG8dIlt3+uVgBI569E9eCebcor9uohtsrZpnI=";
-      })
-    ];
-
-    buildInputs = (old.buildInputs or [ ]) ++ [
-      alsa-lib
-      jemalloc
-      libopus
-      libpulseaudio
-    ];
-
-    meta = {
-      description = "Kotatogram – experimental Telegram Desktop fork";
-      longDescription = ''
-        Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
-
-        It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
-      '';
-      license = lib.licenses.gpl3Only;
-      platforms = lib.platforms.all;
-      homepage = "https://kotatogram.github.io";
-      changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k${version}";
-      maintainers = with lib.maintainers; [ ilya-fedin ];
-      mainProgram = if stdenv.hostPlatform.isLinux then "kotatogram-desktop" else "Kotatogram";
-    };
-  });
-}
diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-qt5.patch b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-qt5.patch
deleted file mode 100644
index 55beb31a7a4d..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/macos-qt5.patch
+++ /dev/null
@@ -1,75 +0,0 @@
-diff --git a/Telegram/SourceFiles/platform/mac/main_window_mac.h b/Telegram/SourceFiles/platform/mac/main_window_mac.h
-index 2a3a59b9cf..16b7b6cdde 100644
---- a/Telegram/SourceFiles/platform/mac/main_window_mac.h
-+++ b/Telegram/SourceFiles/platform/mac/main_window_mac.h
-@@ -10,6 +10,7 @@ https://github.com/telegramdesktop/tdesktop/blob/master/LEGAL
- #include "platform/platform_main_window.h"
- #include "platform/mac/specific_mac_p.h"
- #include "base/timer.h"
-+#include "base/qt/qt_common_adapters.h"
- 
- #include <QtWidgets/QMenuBar>
- #include <QtCore/QTimer>
-@@ -52,7 +53,7 @@ private:
- 	bool nativeEvent(
- 		const QByteArray &eventType,
- 		void *message,
--		qintptr *result) override;
-+		base::NativeEventResult *result) override;
- 
- 	void hideAndDeactivate();
- 	void updateDockCounter();
-diff --git a/Telegram/SourceFiles/platform/mac/main_window_mac.mm b/Telegram/SourceFiles/platform/mac/main_window_mac.mm
-index e95ef79f16..c3381926a9 100644
---- a/Telegram/SourceFiles/platform/mac/main_window_mac.mm
-+++ b/Telegram/SourceFiles/platform/mac/main_window_mac.mm
-@@ -305,7 +305,7 @@ void MainWindow::updateWindowIcon() {
- bool MainWindow::nativeEvent(
- 		const QByteArray &eventType,
- 		void *message,
--		qintptr *result) {
-+		base::NativeEventResult *result) {
- 	if (message && eventType == "NSEvent") {
- 		const auto event = static_cast<NSEvent*>(message);
- 		if (PossiblyTextTypingEvent(event)) {
-diff --git a/Telegram/SourceFiles/platform/mac/notifications_manager_mac.mm b/Telegram/SourceFiles/platform/mac/notifications_manager_mac.mm
-index de28809077..2521428567 100644
---- a/Telegram/SourceFiles/platform/mac/notifications_manager_mac.mm
-+++ b/Telegram/SourceFiles/platform/mac/notifications_manager_mac.mm
-@@ -502,11 +502,11 @@ void Manager::Private::invokeIfNotFocused(Fn<void()> callback) {
- 	} else {
- 		if (!_processesInited) {
- 			_processesInited = true;
--			QObject::connect(&_dnd, &QProcess::finished, [=] {
-+			QObject::connect(&_dnd, QOverload<int, QProcess::ExitStatus>::of(&QProcess::finished), [=] {
- 				_waitingDnd = false;
- 				checkFocusState();
- 			});
--			QObject::connect(&_focus, &QProcess::finished, [=] {
-+			QObject::connect(&_focus, QOverload<int, QProcess::ExitStatus>::of(&QProcess::finished), [=] {
- 				_waitingFocus = false;
- 				checkFocusState();
- 			});
-@@ -536,7 +536,7 @@ void Manager::Private::checkFocusState() {
- 	}
- 	const auto istrue = [](QProcess &process) {
- 		const auto output = process.readAllStandardOutput();
--		DEBUG_LOG(("Focus Check: %1").arg(output));
-+		DEBUG_LOG(("Focus Check: %1").arg(QString::fromUtf8(output)));
- 		const auto result = (output.trimmed() == u"true"_q);
- 		return result;
- 	};
-Submodule Telegram/lib_ui contains modified content
-diff --git a/Telegram/lib_ui/ui/rp_widget.cpp b/Telegram/lib_ui/ui/rp_widget.cpp
-index 0b57704..0d2ca01 100644
---- a/Telegram/lib_ui/ui/rp_widget.cpp
-+++ b/Telegram/lib_ui/ui/rp_widget.cpp
-@@ -62,7 +62,7 @@ TWidget::TWidget(QWidget *parent)
- 		auto format = QSurfaceFormat::defaultFormat();
- 		format.setSwapInterval(0);
- #ifdef Q_OS_MAC
--		format.setColorSpace(QColorSpace::SRgb);
-+		format.setColorSpace(QSurfaceFormat::sRGBColorSpace);
- #endif // Q_OS_MAC
- 		QSurfaceFormat::setDefaultFormat(format);
- 		return true;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24c58fc39df5..52460c86ccd6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -772,6 +772,7 @@ mapAliases {
   kodiPlain = throw "'kodiPlain' has been renamed to/replaced by 'kodi'"; # Converted to throw 2025-10-27
   kodiPlainWayland = throw "'kodiPlainWayland' has been renamed to/replaced by 'kodi-wayland'"; # Converted to throw 2025-10-27
   kodiPlugins = throw "'kodiPlugins' has been renamed to/replaced by 'kodiPackages'"; # Converted to throw 2025-10-27
+  kotatogram-desktop = throw "'kotatogram-desktop' has been removed due to lack of maintenance upstream and using outdated libraries. Consider using '_64gram', 'materialgram' or 'ayugram-desktop' instead"; # Added 2025-11-18
   krb5Full = throw "'krb5Full' has been renamed to/replaced by 'krb5'"; # Converted to throw 2025-10-27
   krunner-pass = throw "'krunner-pass' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53940c029fdc..db539471c812 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11456,10 +11456,6 @@ with pkgs;
     llvmPackages = llvmPackages_18;
   };
 
-  kotatogram-desktop =
-    callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
-      { };
-
   kubeval = callPackage ../applications/networking/cluster/kubeval { };
 
   kubeval-schema = callPackage ../applications/networking/cluster/kubeval/schema.nix { };
