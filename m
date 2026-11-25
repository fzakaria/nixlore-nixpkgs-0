From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] webkitgtk_{4_1,6_0}: 2.54.2 -> 2.54.3
Date: Wed, 25 Nov 2026 10:08:01 +0000
Message-ID: <592968.patch.bc99b03609d9@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/bc99b03609d9e9dd82b979eeae715b854fcdad13
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WebKit/WebKit/compare/webkitgtk-2.54.2...webkitgtk-2.54.3
Changelog: https://webkitgtk.org/2026/11/18/webkitgtk2.54.3-released.html
Security advisory: https://webkitgtk.org/security/WSA-2026-0007.html

(cherry picked from commit 1ffd8227d4e449dccad16baf0d0ae1710908d645)
---
 .../libraries/webkitgtk/default.nix           | 10 ++++-
 .../webkitgtk/fix-flite-dlopen-paths.patch    | 41 +++++++++++++++++++
 2 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/webkitgtk/fix-flite-dlopen-paths.patch

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 3fe7b2521339..abe3890bf950 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -88,7 +88,7 @@ in
 # https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "webkitgtk";
-  version = "2.54.2";
+  version = "2.54.3";
   name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
 
   outputs = [
@@ -103,7 +103,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-p2NFs5G+9iEftats+rLoayhdGM2hfLua3llfElK4YGU=";
+    hash = "sha256-J3nBtG+Idi6EAGUCcboURS3E4ws3BZmBVS2LVit9CGI=";
   };
 
   patches = lib.optionals clangStdenv.hostPlatform.isLinux [
@@ -112,6 +112,12 @@ clangStdenv.mkDerivation (finalAttrs: {
       inherit (addDriverRunpath) driverLink;
     })
 
+    # WebKit uses `dlopen` instead of linking against flite
+    # See: https://commits.webkit.org/324648@main
+    (replaceVars ./fix-flite-dlopen-paths.patch {
+      fliteLib = "${lib.getLib flite}/lib";
+    })
+
     # Workaround to fix cross-compilation for RiscV
     # error: ‘toB3Type’ was not declared in this scope
     # See: https://bugs.webkit.org/show_bug.cgi?id=271371
diff --git a/pkgs/development/libraries/webkitgtk/fix-flite-dlopen-paths.patch b/pkgs/development/libraries/webkitgtk/fix-flite-dlopen-paths.patch
new file mode 100644
index 000000000000..f1390224b88d
--- /dev/null
+++ b/pkgs/development/libraries/webkitgtk/fix-flite-dlopen-paths.patch
@@ -0,0 +1,41 @@
+diff --git a/Source/WebCore/platform/gstreamer/WebKitFliteSourceGStreamer.cpp b/Source/WebCore/platform/gstreamer/WebKitFliteSourceGStreamer.cpp
+index 0fe35c4888df..e7f10e2b1b9e 100644
+--- a/Source/WebCore/platform/gstreamer/WebKitFliteSourceGStreamer.cpp
++++ b/Source/WebCore/platform/gstreamer/WebKitFliteSourceGStreamer.cpp
+@@ -62,24 +62,24 @@ static const FliteLibrary* fliteLibrary()
+     static std::once_flag onceFlag;
+     std::call_once(onceFlag, [] {
+         FliteLibrary loaded {
+-            reinterpret_cast<decltype(&flite_init)>(fliteSymbol("libflite.so.1", "flite_init")),
+-            reinterpret_cast<decltype(&flite_add_lang)>(fliteSymbol("libflite.so.1", "flite_add_lang")),
+-            reinterpret_cast<decltype(&flite_text_to_wave)>(fliteSymbol("libflite.so.1", "flite_text_to_wave")),
+-            reinterpret_cast<decltype(&cst_wave_resample)>(fliteSymbol("libflite.so.1", "cst_wave_resample")),
+-            reinterpret_cast<decltype(&delete_voice)>(fliteSymbol("libflite.so.1", "delete_voice")),
+-            reinterpret_cast<decltype(&delete_wave)>(fliteSymbol("libflite.so.1", "delete_wave")),
+-            reinterpret_cast<void (*)(cst_voice*)>(fliteSymbol("libflite_usenglish.so.1", "usenglish_init")),
+-            reinterpret_cast<cst_lexicon* (*)()>(fliteSymbol("libflite_cmulex.so.1", "cmulex_init")),
++            reinterpret_cast<decltype(&flite_init)>(fliteSymbol("@fliteLib@/libflite.so.1", "flite_init")),
++            reinterpret_cast<decltype(&flite_add_lang)>(fliteSymbol("@fliteLib@/libflite.so.1", "flite_add_lang")),
++            reinterpret_cast<decltype(&flite_text_to_wave)>(fliteSymbol("@fliteLib@/libflite.so.1", "flite_text_to_wave")),
++            reinterpret_cast<decltype(&cst_wave_resample)>(fliteSymbol("@fliteLib@/libflite.so.1", "cst_wave_resample")),
++            reinterpret_cast<decltype(&delete_voice)>(fliteSymbol("@fliteLib@/libflite.so.1", "delete_voice")),
++            reinterpret_cast<decltype(&delete_wave)>(fliteSymbol("@fliteLib@/libflite.so.1", "delete_wave")),
++            reinterpret_cast<void (*)(cst_voice*)>(fliteSymbol("@fliteLib@/libflite_usenglish.so.1", "usenglish_init")),
++            reinterpret_cast<cst_lexicon* (*)()>(fliteSymbol("@fliteLib@/libflite_cmulex.so.1", "cmulex_init")),
+             { }
+         };
+         if (!loaded.init || !loaded.addLang || !loaded.textToWave || !loaded.waveResample || !loaded.deleteVoice || !loaded.deleteWave || !loaded.usenglishInit || !loaded.cmulexInit)
+             return;
+ 
+         static constexpr std::array<std::pair<const char*, const char*>, 4> voices { {
+-            { "libflite_cmu_us_kal.so.1", "register_cmu_us_kal" },
+-            { "libflite_cmu_us_slt.so.1", "register_cmu_us_slt" },
+-            { "libflite_cmu_us_rms.so.1", "register_cmu_us_rms" },
+-            { "libflite_cmu_us_awb.so.1", "register_cmu_us_awb" },
++            { "@fliteLib@/libflite_cmu_us_kal.so.1", "register_cmu_us_kal" },
++            { "@fliteLib@/libflite_cmu_us_slt.so.1", "register_cmu_us_slt" },
++            { "@fliteLib@/libflite_cmu_us_rms.so.1", "register_cmu_us_rms" },
++            { "@fliteLib@/libflite_cmu_us_awb.so.1", "register_cmu_us_awb" },
+         } };
+         for (auto [voiceLibrary, registerFunction] : voices) {
+             if (auto function = reinterpret_cast<cst_voice* (*)(const char*)>(fliteSymbol(voiceLibrary, registerFunction)))
