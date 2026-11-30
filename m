From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] telegram-desktop: unpin widget helper on darwin
Date: Mon, 30 Nov 2026 02:27:43 +0000
Message-ID: <595331.patch.ebe9c8e92436@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/ebe9c8e92436f97c6c4f6a93c98a720f253e25fb
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...esktop-darwin-unpinned-widget-helper.patch | 135 ++++++++++++++++++
 .../telegram/telegram-desktop/unwrapped.nix   |   3 +
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch
new file mode 100644
index 000000000000..99c74450511b
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/telegram-desktop-darwin-unpinned-widget-helper.patch
@@ -0,0 +1,135 @@
+Skip the widget helper CDHash pin in package-managed macOS builds
+
+Linux turns the build identity check off with widget_helper_pinned OFF
+when DESKTOP_APP_USE_PACKAGED is set and DESKTOP_APP_SPECIAL_TARGET is
+empty. This adds the same switch to the Apple branch. Such builds no
+longer generate widget_helper_identity.h, which needs Apple's
+`codesign --display`. Launch() then starts the helper without the code
+signing requirement check and logs "Tgw: The widget helper is not pinned
+in a package-managed build." before each start.
+
+The helper is still stripped and signed ad hoc with the hardened runtime,
+its identifier and TelegramWidgetHelperDirect.entitlements. Builds with
+the mac or macstore special target and builds against ../Libraries keep
+the pin.
+
+diff --git a/Telegram/cmake/telegram_widget_helper.cmake b/Telegram/cmake/telegram_widget_helper.cmake
+index fa64430..b713316 100644
+--- a/Telegram/cmake/telegram_widget_helper.cmake
++++ b/Telegram/cmake/telegram_widget_helper.cmake
+@@ -187,9 +187,18 @@ elseif (APPLE)
+             VERBATIM
+         )
+     endif()
+-    generate_widget_helper_identity(Telegram TelegramWidgetHelper cdhash
+-        IDENTIFIER ${widget_helper_identifier}
+-        ENTITLEMENTS ${widget_helper_entitlements})
++
++    set(widget_helper_pinned ON)
++    if (DESKTOP_APP_USE_PACKAGED AND NOT DESKTOP_APP_SPECIAL_TARGET)
++        set(widget_helper_pinned OFF)
++    endif()
++    if (widget_helper_pinned)
++        set_property(SOURCE ${src_loc}/platform/mac/widget_helper_mac.mm APPEND PROPERTY COMPILE_DEFINITIONS
++            TDESKTOP_WIDGET_HELPER_PINNED)
++        generate_widget_helper_identity(Telegram TelegramWidgetHelper cdhash
++            IDENTIFIER ${widget_helper_identifier}
++            ENTITLEMENTS ${widget_helper_entitlements})
++    endif()
+     add_dependencies(TelegramWidgetHelper_bundle TelegramWidgetHelper)
+     add_dependencies(Telegram TelegramWidgetHelper_bundle)
+ else()
+diff --git a/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm b/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm
+index 49d0a59..9ced9b4 100644
+--- a/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm
++++ b/Telegram/SourceFiles/platform/mac/widget_helper_mac.mm
+@@ -11,7 +11,9 @@ https://github.com/telegramdesktop/tdesktop/blob/master/LEGAL
+ #include "platform/posix/widget_channel_posix.h"
+ #include "platform/posix/widget_reaping_posix.h"
+ #include "platform/posix/widget_stderr_posix.h"
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ #include "widget_helper_identity.h"
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ #include <QtCore/QCryptographicHash>
+ 
+@@ -36,6 +38,7 @@ constexpr auto kArchitecture = "x86_64";
+ #error "The widget helper starts only arm64 or x86_64 slices."
+ #endif // __arm64__ || __x86_64__
+ 
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ struct CFReleaser {
+ 	void operator()(CFTypeRef value) const;
+ };
+@@ -322,6 +325,7 @@ void CFReleaser::operator()(CFTypeRef value) const {
+ 		&& CFNumberGetValue((CFNumberRef)status, kCFNumberSInt64Type, &value)
+ 		&& !(value & kSecCodeStatusValid);
+ }
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ } // namespace
+ 
+@@ -343,6 +347,7 @@ QByteArray BundledPath(const char *relative) {
+ 	}
+ }
+ 
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ RequirementText HelperRequirementText(
+ 		const QString &identifier,
+ 		const QByteArray &path) {
+@@ -405,6 +410,7 @@ RequirementText HelperRequirementText(
+ 		CFDictionaryGetValue(information.get(), kSecCodeInfoCertificates),
+ 		path);
+ }
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ } // namespace details
+ 
+@@ -535,6 +541,7 @@ constexpr auto kCpuType = cpu_type_t(CPU_TYPE_X86_64);
+ 	return QString();
+ }
+ 
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ [[nodiscard]] QString CheckStarted(
+ 		pid_t pid,
+ 		const Requirement &requirement) {
+@@ -568,6 +575,7 @@ constexpr auto kCpuType = cpu_type_t(CPU_TYPE_X86_64);
+ 		? refused(SecurityError("SecCodeCheckValidity", checked))
+ 		: QString();
+ }
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ [[nodiscard]] QString Abandon(pid_t pid, const QString &error) {
+ 	const auto cleanup = CompleteChild(pid, 0, kAbandonWait);
+@@ -626,6 +634,7 @@ Launched Launch(const QStringList &arguments) {
+ 	if (!prepared.isEmpty()) {
+ 		return { .error = std::move(prepared) };
+ 	}
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ 	auto text = details::HelperRequirementText(
+ 		QString::fromLatin1(details::kIdentifier),
+ 		path);
+@@ -636,6 +645,10 @@ Launched Launch(const QStringList &arguments) {
+ 	if (!requirement.error.isEmpty()) {
+ 		return { .error = std::move(requirement.error) };
+ 	}
++#else // TDESKTOP_WIDGET_HELPER_PINNED
++	LOG(("Tgw: The widget helper is not pinned "
++		"in a package-managed build."));
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 
+ 	auto token = QByteArray::number(kChannelDescriptor);
+ 	auto encoded = std::vector<QByteArray>();
+@@ -678,10 +691,12 @@ Launched Launch(const QStringList &arguments) {
+ 		return { .error = SystemError("posix_spawn", error) };
+ 	}
+ 	const auto child = *pid;
++#ifdef TDESKTOP_WIDGET_HELPER_PINNED
+ 	const auto refused = CheckStarted(child, requirement);
+ 	if (!refused.isEmpty()) {
+ 		return { .error = Abandon(child, refused) };
+ 	}
++#endif // TDESKTOP_WIDGET_HELPER_PINNED
+ 	const auto resumeError = (kill(child, SIGCONT) == 0) ? 0 : errno;
+ 	if (resumeError) {
+ 		return { .error = Abandon(child, SystemError("kill", resumeError)) };
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 5f5ab8153587..df90abd545a8 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -44,6 +44,7 @@
   libicns,
   wallet-engine,
   apple-sdk_15,
+  darwin,
   swift,
   nix-update-script,
 }:
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./telegram-desktop-opus-dred.patch
+    ./telegram-desktop-darwin-unpinned-widget-helper.patch
   ];
 
   cargoRoot = "Telegram/ThirdParty/twidget/rust";
@@ -103,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool
     swift
   ];
 
