From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotatogram-desktop: fix build with GLib 2.86
Date: Tue, 18 Nov 2025 13:35:43 +0000
Message-ID: <462895.patch.c4158e607b47@nixpkgs.nixlore.dev>
In-Reply-To: <462895@nixpkgs.nixlore.dev>
References: <462895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462895/commits/c4158e607b4734d7235213584781a91241914351
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/kotatogram-desktop/default.nix   |  1 +
 .../kotatogram-desktop/glib-2.86.patch        | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/glib-2.86.patch

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index ca81dd98029d..2a3ae39447f9 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -60,6 +60,7 @@ telegram-desktop.override {
 
     patches = [
       ./macos-qt5.patch
+      ./glib-2.86.patch
       (fetchpatch {
         url = "https://gitlab.com/mnauw/cppgir/-/commit/c8bb1c6017a6f7f2e47bd10543aea6b3ec69a966.patch";
         stripLen = 1;
diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/glib-2.86.patch b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/glib-2.86.patch
new file mode 100644
index 000000000000..5e7f5dc698ae
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/glib-2.86.patch
@@ -0,0 +1,37 @@
+Submodule Telegram/lib_base contains modified content
+diff --git a/Telegram/lib_base/base/platform/linux/base_url_scheme_linux.cpp b/Telegram/lib_base/base/platform/linux/base_url_scheme_linux.cpp
+index 4197367..f79d2fa 100644
+--- a/Telegram/lib_base/base/platform/linux/base_url_scheme_linux.cpp
++++ b/Telegram/lib_base/base/platform/linux/base_url_scheme_linux.cpp
+@@ -15,7 +15,7 @@
+ #include <kshell.h>
+ #include <ksandbox.h>
+ 
+-#include <gio/gio.hpp>
++#include <giounix/giounix.hpp>
+ #include <snapcraft/snapcraft.hpp>
+ 
+ namespace base::Platform {
+@@ -125,7 +125,7 @@ void RegisterUrlScheme(const UrlSchemeDescriptor &descriptor) {
+ 
+     const auto appId = QGuiApplication::desktopFileName().toStdString();
+     if (!appId.empty()) {
+-        Gio::AppInfo appInfo = Gio::DesktopAppInfo::new_(appId + ".desktop");
++        Gio::AppInfo appInfo = GioUnix::DesktopAppInfo::new_(appId + ".desktop");
+         if (appInfo) {
+             if (appInfo.get_commandline() == commandlineForCreator + " %u") {
+                 appInfo.set_as_default_for_type(handlerType);
+Submodule cmake contains modified content
+diff --git a/cmake/external/glib/CMakeLists.txt b/cmake/external/glib/CMakeLists.txt
+index 3c6fe4b..6f73dc5 100644
+--- a/cmake/external/glib/CMakeLists.txt
++++ b/cmake/external/glib/CMakeLists.txt
+@@ -16,7 +16,7 @@ endfunction()
+ add_cppgir()
+ 
+ include(generate_cppgir.cmake)
+-generate_cppgir(external_glib Gio-2.0)
++generate_cppgir(external_glib GioUnix-2.0)
+ 
+ find_package(PkgConfig REQUIRED)
+ pkg_check_modules(GLIB2 REQUIRED IMPORTED_TARGET glib-2.0 gobject-2.0 gio-2.0 gio-unix-2.0)
