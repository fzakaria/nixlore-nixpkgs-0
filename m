From: "Guillaume Girol" <guillaume.girol@rubycat.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: don't build with sanitizer on
Date: Wed, 29 Jul 2026 07:13:34 +0000
Message-ID: <546987.patch.3c4f31bd1c58@nixpkgs.nixlore.dev>
In-Reply-To: <546987@nixpkgs.nixlore.dev>
References: <546987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546987/commits/3c4f31bd1c580c270495e9a3f87d29dca47e6ffa
X-GitHub-Login: ggirol-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to https://github.com/qt/qtwebengine/blob/e16eed922c7b765f3c9a041ffa5b1d9a2e0edaaa/cmake/QtToolchainHelpers.cmake#L336-L338
when sanitizer is on the embedded chromium is not an official build.
Then the macro DUMP_WILL_NOT_BE_REACHED crashes instead of just printing
on stderr: https://source.chromium.org/chromium/chromium/src/+/main:base/check.cc;drc=78e78403ceca65207ef09360675b0fe86454ee6e;l=58?q=DumpWill&ss=chromium%2Fchromium%2Fsrc
This results in issues like https://github.com/NixOS/nixpkgs/issues/546985

Fixes: https://github.com/NixOS/nixpkgs/issues/546985
---
 pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 1fab79f3eaef..bc861548dbde 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -174,7 +174,6 @@ qtModule {
     "-DQT_FEATURE_webengine_system_ffmpeg=ON"
     # android only. https://bugreports.qt.io/browse/QTBUG-100293
     # "-DQT_FEATURE_webengine_native_spellchecker=ON"
-    "-DQT_FEATURE_webengine_sanitizer=ON"
     "-DQT_FEATURE_webengine_kerberos=ON"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
