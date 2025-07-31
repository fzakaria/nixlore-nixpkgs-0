From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] qt6.qtbase: backport fix for HTTP/2 stream corruption
Date: Thu, 31 Jul 2025 00:45:20 +0000
Message-ID: <429719.patch.36d94b3e6343@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/36d94b3e6343bb15306333ccb5dd126496478c8e
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recommended by KDE.
---
 .../development/libraries/qt-6/modules/qtbase/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index df8286ee8f46..62b18f42dcb5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -80,6 +80,7 @@
   libinput,
   # options
   qttranslations ? null,
+  fetchpatch,
 }:
 
 let
@@ -217,6 +218,13 @@ stdenv.mkDerivation rec {
     ./qmlimportscanner-import-path.patch
     # don't pass qtbase's QML directory to qmlimportscanner if it's empty
     ./skip-missing-qml-directory.patch
+
+    # Backport patch recommended by KDE to fix HTTP2 stream corruption issues
+    # FIXME: remove in 6.9.2
+    (fetchpatch {
+      url = "https://invent.kde.org/qt/qt/qtbase/-/commit/904aec2f372e2981af19bf762583a0ef42ec6bb9.diff";
+      hash = "sha256-bSf4TgYUk7Ariu37NHGQKv6wFArVpQLlnHCTbCFzAfI=";
+    })
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
